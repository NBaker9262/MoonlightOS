# Boot Process

## Objective

Reach interactive Moonlight UI in the fewest stable steps.

## Sequence

1. Firmware hands off to bootloader.
2. Bootloader loads kernel and minimal initramfs.
3. Stage 1 init performs:
   - mount API filesystems
   - detect config mode hotkey state
   - mount persistent state partition
   - select normal/setup/config/recovery mode
4. Stage 2 init performs:
   - configure graphics output
   - bring up networking
   - optional Bluetooth stack for controllers
   - audio route setup
5. Launch wrapper starts Moonlight runtime.

## Failure Policy

- If launch fails once, restart runtime.
- If launch fails repeatedly, switch to recovery mode and preserve logs.
