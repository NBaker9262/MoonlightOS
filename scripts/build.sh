#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK_DIR="$ROOT_DIR/build/work"
OUT_DIR="$ROOT_DIR/build/output"
ISO_NAME="moonlightos-latest.iso"
ISO_PATH="$OUT_DIR/$ISO_NAME"
ROOTFS_DIR="$WORK_DIR/rootfs"
ISO_STAGING="$WORK_DIR/isostaging"

mkdir -p "$WORK_DIR" "$OUT_DIR" "$ROOTFS_DIR" "$ISO_STAGING/boot/grub"

cleanup_rootfs() {
  rm -rf "$ROOTFS_DIR"
  mkdir -p "$ROOTFS_DIR/etc/moonlightos" "$ROOTFS_DIR/init"
}

copy_project_assets() {
  cp "$ROOT_DIR/config/defaults.env" "$ROOTFS_DIR/etc/moonlightos/defaults.env"
  cp "$ROOT_DIR/init/init-stage1.sh" "$ROOTFS_DIR/init/init-stage1.sh"
  cp "$ROOT_DIR/init/launch-moonlight.sh" "$ROOTFS_DIR/init/launch-moonlight.sh"
  chmod +x "$ROOTFS_DIR/init/init-stage1.sh" "$ROOTFS_DIR/init/launch-moonlight.sh"
}

write_grub_cfg() {
  cat > "$ISO_STAGING/boot/grub/grub.cfg" <<'EOF'
set timeout=0
set default=0

menuentry "MoonlightOS" {
  linux /boot/vmlinuz quiet loglevel=3
  initrd /boot/initrd.img
}
EOF
}

write_placeholders() {
  # Placeholder kernel and initrd so CI can validate ISO assembly flow.
  # Replace with real kernel/initramfs outputs when kernel pipeline is integrated.
  printf '%s\n' 'placeholder-kernel' > "$ISO_STAGING/boot/vmlinuz"
  printf '%s\n' 'placeholder-initrd' > "$ISO_STAGING/boot/initrd.img"
}

build_iso() {
  if ! command -v xorriso >/dev/null 2>&1; then
    echo "xorriso is required to build ISO images" >&2
    exit 1
  fi

  xorriso -as mkisofs \
    -R -J \
    -V MOONLIGHTOS \
    -o "$ISO_PATH" \
    "$ISO_STAGING" >/dev/null
}

cleanup_rootfs
copy_project_assets
write_grub_cfg
write_placeholders
build_iso

echo "ISO generated: $ISO_PATH"
