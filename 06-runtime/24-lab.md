# Lab 24 · Investigate, contain and recover from an incident

[Theory and field guide](24-incident.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track L** · Local Ubuntu shell · Bash 5 · Python 3.10+ · no cluster required for the main exercise

Offline lab with Python, jq and coreutils. Optional containment uses only the network cluster. See [the separate rehearsal](../setup/extensions.md#containment-rehearsal).

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Preserve a training copy and read its custody record

```bash
case_dir=$(bash 06-runtime/evidence.sh)
cat "$case_dir/custody.txt"
python3 06-runtime/timeline.py --file "$case_dir/working.jsonl" --source audit
```

### 2. Make an analysis note only on a separate file

```bash
jq -r 'select(.source=="audit") | [.time,.id,.principal,.verb,.object,.status] | @tsv' "$case_dir/working.jsonl" > "$case_dir/review.tsv"
cat "$case_dir/review.tsv"
```

## Verification

```bash
(cd "$case_dir" && sha256sum -c SHA256SUMS)
jq -s '[.[]|select(.object=="secrets/receipt")|.status]' "$case_dir/working.jsonl"
```

**Read the result.** Expect original.jsonl OK and the sequence 403, 200, 403. The binding existed in the sample from 08:02:03 until 08:03:00 UTC, a 57-second interval. The successful GET was 19 seconds after its creation.

## Troubleshooting

A failed integrity check means stop using the copy, preserve the discrepancy and return to the authorized source. Do not regenerate a trusted checksum from altered evidence. Never delete real evidence as part of lab cleanup.

## Cleanup and rollback

```bash
# Synthetic exercise files only
rm -f -- "$case_dir/original.jsonl" "$case_dir/working.jsonl" "$case_dir/review.tsv" "$case_dir/SHA256SUMS" "$case_dir/custody.txt"
rmdir "$case_dir"
```

[Two exercises](../practice/exercises.md#unit-24) · [Solutions](../practice/answers.md#unit-24) · [Sources](24-incident.md#official-references)
