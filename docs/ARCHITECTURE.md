# MoonlightOS Architecture

## Mission

MoonlightOS behaves like firmware for game streaming. The system boots directly to Moonlight with minimum layers between power-on and stream start.

## System Layers

1. Firmware/Bootloader
2. Linux kernel + required modules
3. Minimal init and service supervisor
4. Network and graphics readiness checks
5. Moonlight runtime environment

## Core Subsystems

- `init/`: Stage-based boot sequence and fault recovery.
- `graphics/`: KMS mode setting, optional gamescope, display policy.
- `network/`: Link management, latency diagnostics, host discovery.
- `config/`: First boot wizard, persistent config store, hidden setup UI.
- `updater/`: Atomic image updates with rollback.
- `recovery/`: Safe mode boot and factory reset tooling.

## Runtime Modes

- Normal mode: Boot to Moonlight launcher path.
- Setup mode: First boot wizard before entering normal mode.
- Config mode: Hidden boot key opens configuration interface.
- Recovery mode: Boot fallback environment for rollback/reset.
- Developer mode: Opt-in diagnostics and shell access.

## Reliability Strategy

- Restart Moonlight session manager on crash.
- Escalate to controlled reboot after repeated failures.
- Separate mutable state partition from immutable root.
- Keep configuration schema versioned for safe upgrades.
