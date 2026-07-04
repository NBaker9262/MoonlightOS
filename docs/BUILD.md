# Build Instructions

## Supported Host Platforms

- Linux preferred
- Windows with WSL recommended for Linux image assembly

## Dependencies

- GNU make
- bash
- xorriso
- squashfs-tools
- grub-pc-bin or grub-efi binaries
- qemu-system-x86_64 (optional test boot)

## Preflight

Run dependency checks before building:

```bash
./scripts/check-deps.sh
```

## Build Command

```bash
./scripts/build.sh
```

PowerShell wrapper:

```powershell
./scripts/build.ps1
```

## Output

- ISO path: `build/output/moonlightos-latest.iso`
