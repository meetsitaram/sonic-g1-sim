# Setup Notes — SONIC G1 Sim

## Prerequisites
- Ubuntu 24.04
- NVIDIA GPU with drivers (v580 tested)
- `git-lfs` (install via apt if missing)
- Passwordless sudo (or run scripts in a terminal manually)

## Step 1: Install System Dependencies
```bash
bash scripts/00_install_prerequisites.sh
```
Installs: Docker Engine, NVIDIA Container Toolkit, Git LFS.

> **Note on sudo**: The scripts use `sudo`. If running non-interactively, configure passwordless sudo first:
> ```bash
> echo "$USER ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/$USER
> ```

> **Note on Docker group**: After Docker is installed, activate the group without re-login using:
> ```bash
> sg docker -c "<your command>"
> ```

## Step 2: Clone Upstream Repo
```bash
bash scripts/01_clone_repo.sh
# Clones NVlabs/GR00T-WholeBodyControl to ~/Projects/GR00T-WholeBodyControl
```

### Pull LFS model files (two-step required)
A plain `git lfs pull` does not reliably download files. Use:
```bash
cd ~/Projects/GR00T-WholeBodyControl
git lfs fetch origin --recent
git lfs checkout
```
This pulls ~956MB of LFS objects (robot meshes + ONNX model weights).

## Step 3: Install Python Environment
```bash
cd ~/Projects/GR00T-WholeBodyControl
bash install_scripts/install_mujoco_sim.sh
```
Creates `.venv_sim` with Python 3.10, MuJoCo, PyTorch, Pinocchio, Unitree SDK2.

### Additional packages needed
The install script doesn't include everything the standalone WBC runner needs:
```bash
source .venv_sim/bin/activate
uv pip install onnxruntime pynput
```

## Step 4: Fix Robot Config (upstream yaml has stale model filenames)
Edit `decoupled_wbc/sim2mujoco/resources/robots/g1/g1_gear_wbc.yaml`:
```yaml
# Change:
policy_path: "policy/ft92.onnx"
walk_policy_path: "policy/ft109.onnx"

# To:
policy_path: "policy/GR00T-WholeBodyControl-Balance.onnx"
walk_policy_path: "policy/GR00T-WholeBodyControl-Walk.onnx"
```

## Step 5: Run
```bash
cd ~/Projects/GR00T-WholeBodyControl
source .venv_sim/bin/activate
DISPLAY=:1 python decoupled_wbc/sim2mujoco/scripts/run_mujoco_gear_wbc.py
```

> **Note**: `DISPLAY=:1` is needed if `$DISPLAY` is not set in your shell. Adjust to match your X server (check with `ls /tmp/.X11-unix`).

## Keyboard Controls (in MuJoCo viewer)
| Key | Action |
|-----|--------|
| W / S | Forward / Backward |
| A / D | Strafe Left / Right |
| Q / E | Rotate Left / Right |
