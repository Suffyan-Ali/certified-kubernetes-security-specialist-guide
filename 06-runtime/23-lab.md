# Lab 23 · Correlate signs of trouble across infrastructure

[Theory and field guide](23-signals.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track L** · Local Ubuntu shell · Bash 5 · Python 3.10+ · no cluster required for the main exercise

Offline Ubuntu shell with Python 3.10+ and jq 1.6+. Everything here is synthetic. No node access is needed.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Compare the complete timeline with application and host records

```bash
python3 06-runtime/timeline.py
python3 06-runtime/timeline.py --source host
python3 06-runtime/timeline.py --source application
```

### 2. Compare policy decisions with API decisions

```bash
python3 06-runtime/timeline.py --source flow
python3 06-runtime/timeline.py --source audit
```

## Verification

```bash
jq -sr 'group_by(.source)[] | [.[0].source,length] | @tsv' 06-runtime/records.jsonl
jq -r 'select(.podUID=="demo-71") | [.time,.source,.workload] | @tsv' 06-runtime/records.jsonl
```

**Read the result.** Expect 11 records comprising five audit events, two flows, two application events, one host record and one runtime record. Two records explicitly share demo-71. Neither drop establishes disclosure. The successful Secret read needs investigation.

## Troubleshooting

A null field may simply belong to a different data source. Check the original JSON before interpreting an empty filter. Normalize time zones and confirm UIDs rather than joining by name alone.

## Cleanup and rollback

Read-only exercise. Keep the supplied files unchanged. Delete temporary copies if you made any.

[Two exercises](../practice/exercises.md#unit-23) · [Solutions](../practice/answers.md#unit-23) · [Sources](23-signals.md#official-references)
