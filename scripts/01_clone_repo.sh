#!/usr/bin/env bash
# 01_clone_repo.sh
# Clones the GR00T-WholeBodyControl (SONIC) repository with LFS assets
set -euo pipefail

REPO_URL="https://github.com/NVlabs/GR00T-WholeBodyControl.git"
INSTALL_DIR="${SONIC_DIR:-$HOME/Projects/GR00T-WholeBodyControl}"

echo "=== SONIC G1 Sim — Cloning Repository ==="
echo "  Target: ${INSTALL_DIR}"

mkdir -p "$(dirname "$INSTALL_DIR")"

if [ -d "$INSTALL_DIR/.git" ]; then
    echo "  Repository already exists. Pulling latest changes..."
    cd "$INSTALL_DIR"
    git pull
    git lfs pull
else
    echo "  Cloning ${REPO_URL} ..."
    git clone "$REPO_URL" "$INSTALL_DIR"
    cd "$INSTALL_DIR"
    git lfs pull
fi

echo ""
echo "=== Repository ready at: ${INSTALL_DIR} ==="
