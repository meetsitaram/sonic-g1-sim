#!/usr/bin/env bash
# setup_and_run.sh
# One-shot: install prereqs, clone repo, build docker, and print next steps
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "============================================="
echo "  SONIC for Unitree G1 — Full Setup"
echo "============================================="
echo ""

# Step 0: Prerequisites
echo ">>> Step 1/3: Installing prerequisites..."
bash "$SCRIPT_DIR/scripts/00_install_prerequisites.sh"
echo ""

# Step 1: Clone
echo ">>> Step 2/3: Cloning GR00T-WholeBodyControl..."
bash "$SCRIPT_DIR/scripts/01_clone_repo.sh"
echo ""

# Step 2: Docker
echo ">>> Step 3/3: Setting up Docker environment..."
INSTALL_DIR="${SONIC_DIR:-$HOME/Projects/GR00T-WholeBodyControl}"
cd "$INSTALL_DIR"

echo "Pulling pre-built Docker image..."
./docker/run_docker.sh --install --root

echo ""
echo "============================================="
echo "  Setup complete!"
echo "============================================="
echo ""
echo "You should now be inside the Docker container."
echo "Run the simulation with:"
echo ""
echo "  python gr00t_wbc/control/main/teleop/run_g1_control_loop.py"
echo ""
echo "Press ] to activate the policy, then use WASD to move."
echo "============================================="
