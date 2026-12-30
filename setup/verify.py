"""Run from any directory with Python 3.10+, PyYAML 6 and Bash 5. No network calls."""
from pathlib import Path
import json
import re
import subprocess
from urllib.parse import unquote
import yaml

base = Path(__file__).resolve().parents[1]
files = sorted(f for f in base.rglob("*") if f.is_file()
               and not set(f.relative_to(base).parts) & {".git", ".venv", "__pycache__"})
if not __debug__:
    raise SystemExit("Run without Python optimization. Checks use assert.")


class CheckedLoader(yaml.SafeLoader):
    pass


def mapping(loader, node, deep=False):
    value = {}
    for k, v in node.value:
        key = loader.construct_object(k, deep=True)
        assert key not in value, f"duplicate key {key} at {k.start_mark}"
        value[key] = loader.construct_object(v, deep=True)
    return value


CheckedLoader.add_constructor(yaml.resolver.BaseResolver.DEFAULT_MAPPING_TAG, mapping)


def parse(text):
    return list(yaml.load_all(text, Loader=CheckedLoader))


def check_bash(text, name):
    run = subprocess.run(["bash", "-n"], input=text, text=True, capture_output=True)
    assert run.returncode == 0, (name, run.stderr)


def headings(text):
    return {re.sub(r'[^\w -]', '', h.lower()).replace(' ', '-')
            for h in re.findall(r"^#{1,6} (.*)$", text, re.M)}


nlinks = nfences = njson = npy = nsh = nyaml = nyfiles = nmd = 0
docs = {}
for f in files:
    rel = str(f.relative_to(base))
    raw = f.read_text()
    assert raw.strip(), f"empty file {rel}"
    assert not re.search(r"-----BEGIN (?:[A-Z ]+ )?PRIVATE KEY-----|gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{40,}|AKIA[A-Z0-9]{16}|^ *(?:client-key-data|client-certificate-data|password|token):\s+\S+", raw, re.M), rel
    assert not re.search(r"\b(?:TO[D]O|FI[X]ME|T[B]D)\b", raw), rel
    assert f.suffix not in {'.key', '.pem', '.kubeconfig', '.token', '.p12'}, rel
    if f.suffix == ".py":
        compile(raw, rel, 'exec')
        npy += 1
    if f.suffix == ".sh":
        check_bash(raw, rel)
        nsh += 1
    if f.suffix in {".json", ".jsonl"}:
        for row in ([raw] if f.suffix == ".json" else raw.splitlines()):
            assert isinstance(json.loads(row), dict), rel
            njson += 1
    if f.suffix == ".yaml":
        docs[f.name] = parse(raw)
        nyfiles += 1
        for d in docs[f.name]:
            nyaml += 1
            if isinstance(d, list):
                assert f.name == 'marker.yaml' and d[0]['source'] == 'syscall'
                continue
            assert d["apiVersion"] and d["kind"], rel
            if d["kind"] not in ("Cluster", "Policy"):
                assert d["metadata"]["name"], rel
            if d["kind"] in ("Pod", "Service", "Ingress", "ServiceAccount", "NetworkPolicy",
                             "Role", "RoleBinding", "ResourceQuota", "LimitRange", "PeerAuthentication"):
                assert d["metadata"]["namespace"] == "workshop", rel
            for node in d.get("nodes", []):
                for patch in node.get("kubeadmConfigPatches", []):
                    assert parse(patch)[0]["kind"] == "ClusterConfiguration"
    if f.suffix != ".md":
        continue
    nmd += 1
    assert len(re.findall(r'^```', raw, re.M)) % 2 == 0, rel
    for block in re.findall(r'^```bash\n(.*?)^```', raw, re.M | re.S):
        check_bash(block, rel)
        nfences += 1
    prose = re.sub(r'^```[^\n]*\n.*?^```', '', raw, flags=re.M | re.S)
    for target in re.findall(r'\]\(([^)\n]+)\)', prose):
        if target.startswith("https://"):
            continue
        path, _, anchor = unquote(target).partition("#")
        ref = (f.parent / path).resolve() if path else f
        assert ref.is_relative_to(base) and ref.exists(), (rel, target)
        if anchor:
            assert anchor in headings(ref.read_text()), (rel, target)
        nlinks += 1

nested = (base/"04-microservices/storage-lab.sh").read_text()
inline = re.findall(r"<<YAML\n(.*?)\nYAML", nested, re.S)
assert len(inline) == 2
assert parse(inline[0])[0]["kind"] == "EncryptionConfiguration"
assert parse(parse(inline[1])[0]["nodes"][0]["kubeadmConfigPatches"][0])[0]["apiServer"]
assert len(docs["net.yaml"][0]["nodes"]) == 3
for name in ["web.yaml", "cross-node.yaml"]:
    pod, svc = docs[name]
    assert svc["spec"]["selector"].items() <= pod["metadata"]["labels"].items()
    assert svc["spec"]["ports"][0]["targetPort"] == pod["spec"]["containers"][0]["ports"][0]["containerPort"]
route = docs["route.yaml"][0]["spec"]
assert route["rules"][0]["host"] in route["tls"][0]["hosts"]
assert route["rules"][0]["http"]["paths"][0]["backend"]["service"]["name"] == svc["metadata"]["name"]
assert {v['protocol'] for v in docs["allow.yaml"][0]["spec"]["egress"][0]["ports"]} == {'TCP','UDP'}
for name in ("registry.yaml", "admission.yaml"):
    policy, binding = docs[name]
    assert binding["spec"]["policyName"] == policy["metadata"]["name"]
    assert binding["spec"]["matchResources"]["namespaceSelector"]["matchLabels"]["kubernetes.io/metadata.name"] == "workshop"
sa, role, binding = docs["reader.yaml"]
assert role["metadata"]["name"] == binding["roleRef"]["name"]
assert sa["metadata"]["name"] == binding["subjects"][0]["name"]
assert set(role["rules"][0]["verbs"]) == {"get", "list", "watch"}
spec = docs["safe.yaml"][0]["spec"]
assert spec["securityContext"]["runAsNonRoot"] is True
assert spec["securityContext"]["seccompProfile"]["type"] == "RuntimeDefault"
ctx = spec["containers"][0]["securityContext"]
assert ctx["capabilities"]["drop"] == ["ALL"] and not ctx["allowPrivilegeEscalation"]
assert ctx["readOnlyRootFilesystem"] and spec["automountServiceAccountToken"] is False
assert docs["audit-policy.yaml"][0]["rules"][0]["level"] == "Metadata"

matrix = (base/"COVERAGE.md").read_text()
assert matrix.count("#verification)") == 26
assert sum(map(int, re.findall(r' · (\d+)%', matrix))) == 100
for n in range(1, 27):
    code = f"{n:02}"
    pair = list(base.glob(f"0*-*/{code}-*.md"))
    assert len(pair) == 2, code
    for file in pair:
        assert str(file.relative_to(base)) in matrix
        if file.name.endswith("lab.md"):
            names = ["Procedure", "Verification", "Troubleshooting", "Cleanup and rollback"]
        else:
            names = ["What you will learn", "Start with a problem", "Key terms", "How it works",
                     "Read the configuration", "Practice the control", "Production considerations",
                     "CKS practice tip", "Official references"]
            assert "](https://" in file.read_text().split("## Official references")[1]
        assert all(f"## {title}\n" in file.read_text() for title in names), file
    for book in ["exercises", "answers"]:
        unit = (base/f"practice/{book}.md").read_text().split(f"## Unit {code}\n")[1].split("## Unit ")[0]
        assert unit.count("**A.**") == unit.count("**B.**") == 1, code
for key in "ab":
    paper = (base/f"practice/mock-{key}.md").read_text()
    points = [int(s) for s in re.findall(r"\*\*(\d+) points", paper)]
    assert len(points) == 15 and sum(points) == 100
    answers = (base/"practice/mock-solutions.md").read_text()
    for i in range(1,16):
        assert f"### {key.upper()}{i:02} · " in answers
print(f"PASS {len(files)} files, {nmd} Markdown pages, {nlinks} local link occurrences")
print(f"PASS {nyfiles} YAML files, {nyaml} YAML documents, nested patches and {njson} JSON objects")
print(f"PASS {nsh} shell scripts, {nfences} Bash blocks and {npy} Python files")
print("PASS 26 pairs, two books of 52 tasks/answers and two 100-point papers")
print("PASS selected manifest relationships and limited sensitive-pattern checks")
