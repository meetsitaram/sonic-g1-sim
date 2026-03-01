#!/usr/bin/env bash
# 00_install_prerequisites.sh
# Installs Docker, NVIDIA Container Toolkit, and Git LFS on Ubuntu 22.04
set -euo pipefail

echo "=== SONIC G1 Sim — Installing Prerequisites ==="

# ---- Git & Git LFS ----
echo "[1/3] Installing Git and Git LFS..."
sudo apt-get update -qq
sudo apt-get install -y git git-lfs curl ca-certificates gnupg
git lfs install

# ---- Docker Engine ----
if command -v docker &>/dev/null; then
    echo "[2/3] Docker already installed: $(docker --version)"
else
    echo "[2/3] Installing Docker Engine..."
    sudo install -m 0755 -d /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
        sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    sudo chmod a+r /etc/apt/keyrings/docker.gpg

    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
      https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | \
      sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

    sudo apt-get update -qq
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

    # Allow running docker without sudo
    sudo usermod -aG docker "$USER"
    echo "  → Added $USER to docker group. Log out/in or run 'newgrp docker' to activate."
fi

# ---- NVIDIA Container Toolkit ----
if dpkg -l | grep -q nvidia-container-toolkit; then
    echo "[3/3] NVIDIA Container Toolkit already installed."
else
    echo "[3/3] Installing NVIDIA Container Toolkit..."
    distribution=$(. /etc/os-release; echo "$ID$VERSION_ID")
    curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | \
        sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg
    curl -s -L "https://nvidia.github.io/libnvidia-container/${distribution}/libnvidia-container.list" | \
        sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | \
        sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list > /dev/null

    sudo apt-get update -qq
    sudo apt-get install -y nvidia-container-toolkit
    sudo nvidia-ctk runtime configure --runtime=docker
    sudo systemctl restart docker
fi

echo ""
echo "=== Prerequisites installed successfully ==="
echo "If Docker was just installed, run:  newgrp docker"
