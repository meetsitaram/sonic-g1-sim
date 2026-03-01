#!/usr/bin/env bash
# 02_docker_setup.sh
# Pulls the pre-built Docker image and starts a container with GPU access
set -euo pipefail

INSTALL_DIR="${SONIC_DIR:-$HOME/Projects/GR00T-WholeBodyControl}"

echo "=== SONIC G1 Sim — Docker Setup ==="

if [ ! -d "$INSTALL_DIR" ]; then
    echo "ERROR: Repository not found at ${INSTALL_DIR}"
    echo "Run ./scripts/01_clone_repo.sh first."
    exit 1
fi

cd "$INSTALL_DIR"

# Check for NVIDIA GPU
if ! nvidia-smi &>/dev/null; then
    echo "WARNING: nvidia-smi not found. GPU may not be available in container."
fi

echo ""
echo "Choose setup mode:"
echo "  1) Pull pre-built image (faster, runs as root)"
echo "  2) Build image locally (runs as your user)"
echo ""
read -rp "Enter 1 or 2 [default: 1]: " choice
choice="${choice:-1}"

case "$choice" in
    1)
        echo "Pulling pre-built image and starting container..."
        ./docker/run_docker.sh --install --root
        ;;
    2)
        echo "Building image locally and starting container..."
        ./docker/run_docker.sh --build
        ;;
    *)
        echo "Invalid choice. Defaulting to pre-built image."
        ./docker/run_docker.sh --install --root
        ;;
esac
