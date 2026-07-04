# MoonlightOS

MoonlightOS is an appliance-style Linux distribution designed for one purpose: launch Moonlight as quickly and reliably as possible for low-latency game streaming.

## Design Goals

- Lowest practical input-to-photon latency
- Fast boot to Moonlight
- Stable and predictable runtime
- Minimal software surface area
- Immutable-by-default operating model

## Non-Goals

- General desktop usage
- Arbitrary app installation by default
- Traditional Linux distribution workflows

## Repository Layout

- `kernel/`: Kernel config and patch set
- `init/`: Early boot and service orchestration scripts
- `system/`: System defaults and runtime profiles
- `moonlight/`: Moonlight integration files
- `config/`: Setup wizard and system configuration schema
- `network/`: Networking optimization scripts and profiles
- `bluetooth/`: Controller pairing helpers and profiles
- `audio/`: Audio route and latency tuning configuration
- `graphics/`: Display pipeline tuning and launch wrappers
- `updater/`: Atomic update strategy and tools
- `recovery/`: Recovery and rollback logic
- `scripts/`: Build and development scripts
- `docs/`: Architecture and operational documentation
- `tests/`: Smoke tests and integration checks
- `build/`: Build system assets and generated artifacts
- `tools/`: Utility tools for development and diagnostics

## Quick Start

### Linux/macOS

```bash
./scripts/build.sh
```

### Windows PowerShell

```powershell
./scripts/build.ps1
```

Both commands generate an ISO in `build/output/`.

## Current Status

This repository currently includes the architecture, boot orchestration skeleton, build pipeline scaffolding, and CI release wiring. The runtime image and first-boot wizard implementation iterate from this baseline.

This was created by Artificial Intelligence and thus has no likeliness to receive any updates, it is just a cool idea idea I had. 