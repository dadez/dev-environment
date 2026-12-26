#!/usr/bin/bash

NVIM_CONFIG_DIR="/home/dadez/.config/nvim"
NVIM_SHARE_DIR="/home/dadez/.local/share/nvim"
NVIM_STATE_DIR="/home/dadez/.local/state/nvim"
NVIM_CACHE_DIR="/home/dadez/.cache/nvim"

# Check if the nvim config is kickstart based
if [ ! -d "$NVIM_CONFIG_DIR/lua/kickstart" ]; then
  echo "=== First run: Initializing nvim with default config ==="

  # Remove existing content if any (volume might be empty but dir exists)
  rm -r "$NVIM_CONFIG_DIR" || true
  rm -rf "$NVIM_CONFIG_DIR" 2>/dev/null || true
  rm -rf "$NVIM_SHARE_DIR" 2>/dev/null || true
  rm -rf "$NVIM_STATE_DIR" 2>/dev/null || true
  rm -rf "$NVIM_CACHE_DIR" 2>/dev/null || true

  if [ -d "/tmp/nvim_saved" ]; then
    echo "Copying nvim configuration from /tmp/nvim_saved..."
    mkdir -p "$NVIM_CONFIG_DIR"

    # copy with overwrite
    cp -r /tmp/nvim_saved/* "$NVIM_CONFIG_DIR/" 2>/dev/null || true

    echo "=== nvim Configuruation copied! ==="
  fi

  echo "=== Default nvim Initialization complete! ==="
fi


## zsh history
if [ ! -d "/home/dadez/.local/state/zsh" ]; then
  mkdir -vp /home/dadez/.local/state/zsh
fi

# exec CMD
exec "$@"
