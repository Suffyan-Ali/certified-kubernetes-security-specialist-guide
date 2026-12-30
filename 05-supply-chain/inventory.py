"""Read an SPDX 2 JSON or CycloneDX JSON inventory and find an exact package."""
import json
import sys
from pathlib import Path

if len(sys.argv) != 3:
    sys.exit("Usage: python3 inventory.py FILE.json PACKAGE")
data = json.loads(Path(sys.argv[1]).read_text())
if data.get("spdxVersion", "").startswith("SPDX-2."):
    items, field = data.get("packages", []), "versionInfo"
elif data.get("bomFormat") == "CycloneDX":
    items, field = data.get("components", []), "version"
else:
    sys.exit("Unsupported inventory format")
print("Top-level entries:", len(items))
matches = [p for p in items if p.get("name") == sys.argv[2]]
if not matches:
    sys.exit("No exact match at this level. Inspect nested components and scan coverage.")
for p in matches:
    print(p["name"], p.get(field, "unknown"))
