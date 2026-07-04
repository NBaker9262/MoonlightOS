# Developer Guide

## Modes

- Default mode: appliance runtime only
- Developer mode: opt-in shell, SSH, profiling tools

## Local Validation

- Build ISO
- Boot in QEMU smoke test
- Validate Moonlight launcher path and restart behavior

## Coding Practices

- Keep boot path deterministic
- Avoid adding background daemons without explicit justification
- Document every new always-on service
