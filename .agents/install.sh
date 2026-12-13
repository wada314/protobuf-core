#!/usr/bin/env bash
set -euo pipefail

# Ensure stable Rust toolchain has rustfmt and clippy without replacing
# a preinstalled lower-layer toolchain in place (avoids OverlayFS EXDEV).
if rustup toolchain list | grep -q '^stable'; then
  rustup component add --toolchain stable rustfmt clippy
else
  rustup toolchain install stable --no-self-update --component rustfmt,clippy
fi
