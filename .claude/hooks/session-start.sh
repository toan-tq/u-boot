#!/bin/bash
set -euo pipefail

# Only run this hook in Claude Code Web environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "Installing U-Boot build dependencies..."

# Update package lists (non-fatal if it fails)
apt-get update -qq || echo "Warning: apt-get update had some issues, continuing anyway..."

# Install ARM cross-compilation toolchain and build dependencies
DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
  gcc-arm-linux-gnueabihf \
  build-essential \
  bison \
  flex \
  libssl-dev \
  device-tree-compiler \
  bc \
  2>&1 | grep -v "^debconf: " || true

# Set up CROSS_COMPILE environment variable for ARM builds
if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  echo 'export CROSS_COMPILE=arm-linux-gnueabihf-' >> "$CLAUDE_ENV_FILE"
fi

echo "U-Boot build dependencies installed successfully!"
