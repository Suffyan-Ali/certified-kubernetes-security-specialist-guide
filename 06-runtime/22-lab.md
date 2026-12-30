# Lab 22 · Detect unexpected behavior with Falco

[Theory and field guide](22-behavior.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track U** · Disposable Ubuntu 24.04 VM with sudo and console access

Dedicated Ubuntu VM with Falco 0.42 or newer supporting the listed flags, a compatible modern eBPF driver and sudo. Follow the [tool setup](../setup/extensions.md#falco). Avoid a second instance alongside an existing sensor. Offline alternative uses Python.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Read the offline marker and validate the rule

```bash
python3 06-runtime/timeline.py --source runtime
falco --version
sudo falco -V "$PWD/06-runtime/marker.yaml"
```

### 2. On the dedicated idle VM start a bounded sensor in terminal A

```bash
sudo timeout 90s falco -r "$PWD/06-runtime/marker.yaml" -o stdout_output.enabled=true
```

### 3. After initialization in terminal B run a control and a marker

```bash
/usr/bin/echo ordinary-training-event
/usr/bin/echo cks-lab-marker
```

## Verification

```bash
# In B, repeat the marker during the observation window
/usr/bin/echo cks-lab-marker
```

**Read the result.** In terminal A expect a marker notice for each marker execution and none for the ordinary message. Stop with Ctrl+C or wait for the timeout. The synthetic event with podUID demo-71 is only example data. It cannot confirm a working sensor.

## Troubleshooting

Check that the executable was external, the custom file loaded and the event class supported. If the driver is unavailable use the offline trace and mark the live test pending. Do not turn off other security controls to force it to start.

## Cleanup and rollback

The foreground process exits within 90 seconds. Stop it sooner with Ctrl+C. No persistent rules were installed. Return the dedicated VM to its snapshot if you installed the driver for this test.

[Two exercises](../practice/exercises.md#unit-22) · [Solutions](../practice/answers.md#unit-22) · [Sources](22-behavior.md#official-references)
