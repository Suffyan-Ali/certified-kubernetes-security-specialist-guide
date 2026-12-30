# Command reference

[Home](../README.md) · [Troubleshooting](troubleshooting.md) · [Glossary](glossary.md)

Use these in the named disposable environment from [setup](../setup/README.md). Commands referring to a particular object need its lab running. Each group stands alone. Read the destination and identity first. Avoid piping entire sensitive objects into logs.

## Context and access

```bash
source setup/select.sh core
kubectl config current-context
k auth whoami
k get ns workshop --show-labels
k api-resources --namespaced=true
k explain pod.spec.containers.securityContext --recursive
who=system:serviceaccount:workshop:watcher
k auth can-i list pods --as="$who"
k auth can-i get pods --subresource=log --as="$who"
k auth can-i get secrets --as="$who"
kubectl --context "$CKS_CONTEXT" -n default auth can-i list pods --as="$who"
k get role,rolebinding
k describe rolebinding watch-here
```

Use [Lab 06](../02-cluster-hardening/06-lab.md). A RoleBinding applies only in its namespace even when it names a ClusterRole. Look for other RoleBindings and ClusterRoleBindings before concluding an action was revoked. Impersonation requires permission. A real token can carry additional group memberships.

## Preview and inspect workload state

```bash
source setup/select.sh core
k apply --dry-run=server -f 04-microservices/safe.yaml
k get validatingadmissionpolicies,validatingadmissionpolicybindings
k get resourcequota,limitrange
k get events --sort-by=.metadata.creationTimestamp
k get pod ledger -o jsonpath='{.spec.serviceAccountName}{"\n"}{.spec.nodeName}{"\n"}{.status.containerStatuses[*].imageID}{"\n"}'
k exec ledger -- id
k exec ledger -- grep -E 'CapEff|Seccomp|NoNewPrivs' /proc/1/status
k exec ledger -- cat /scratch/state
```

For ledger use [Lab 14](../04-microservices/14-lab.md). `--dry-run=client` prepares an object locally. `--dry-run=server` asks the API to process it without persistence. A running process is needed for the last three commands. Keep image name, image ID and platform together when comparing releases.

## Network and TLS

```bash
source setup/select.sh net
k get networkpolicy -o wide
k describe networkpolicy shop-in
k get pods -o wide --show-labels
k get service shop
k get endpointslice -l kubernetes.io/service-name=shop
k exec client -- nslookup shop.workshop.svc.cluster.local
k exec client -- wget -T 3 -qO- http://shop/
k exec guest -- wget -T 3 -qO- http://shop/
```

Use the end of [Lab 01](../01-cluster-setup/01-lab.md). For [Lab 03](../01-cluster-setup/03-lab.md) return to its core terminal while the port forward and certificate directory exist.

```bash
k get ingressclass
k describe ingress shop
openssl x509 -in "$certdir/cert" -noout -subject -dates -ext subjectAltName
curl --noproxy '*' --cacert "$certdir/cert" --resolve shop.cks.test:18443:127.0.0.1 https://shop.cks.test:18443/
```

## Host VM and local evidence

```bash
hostname
id
sudo ss -lntup
sudo aa-status
sudo systemctl status cks-demo --no-pager
sudo journalctl -u cks-demo --since '15 minutes ago' --no-pager
```

Use the host group on U only. An inactive unit can return a nonzero status. The next group uses the supplied local files.

```bash
python3 05-supply-chain/inventory.py 05-supply-chain/sample.json example-format
python3 06-runtime/timeline.py --source audit
jq -r -f 06-runtime/filter.jq 06-runtime/audit-sample.jsonl
jq -r 'select(.source=="flow") | [.time,.workload,.target,.verdict] | @tsv' 06-runtime/records.jsonl
```

## Changes and recovery

- For a preview compare the intended target, namespace, verb and version with the task. Never preview the negative fixture as a live create.
- Record only the relevant non-secret fields before editing. For a Deployment, `kubectl rollout history deployment/NAME -n NS` shows available revisions. Use real lab names in place of NAME and NS.
- A Deployment rollback changes a Pod template. It cannot revert an RBAC binding, a Secret, an admission policy or external data. Restore each separately from a trusted record.
- Check `kubectl rollout status` and the actual service path. Recheck the original denied action with its original low-privilege identity.
