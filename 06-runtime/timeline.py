"""Compact view of the supplied synthetic incident, not an arbitrary production log parser."""
import argparse
import json
from collections import Counter
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument("--source", choices=["audit", "host", "application", "flow", "runtime"])
parser.add_argument("--file", type=Path, default=Path(__file__).with_name("records.jsonl"))
args = parser.parse_args()
events = [json.loads(x) for x in args.file.read_text().splitlines() if x.strip()]
for x in sorted(events, key=lambda e: e["time"]):
    if args.source and x["source"] != args.source:
        continue
    detail = " ".join(str(x[k]) for k in ("id","principal","verb","object","workload","target","verdict","status","node","podUID","process","reason") if k in x)
    print(x["time"], x["source"], detail)
print("All source counts:", dict(sorted(Counter(e["source"] for e in events).items())))
