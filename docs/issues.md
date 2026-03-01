# Issues Encountered — SONIC G1 Sim

## 1. Sudo requires interactive terminal
**Problem**: Scripts use `sudo apt-get`. Running non-interactively (e.g., from a tool without a TTY) fails:
```
sudo: a terminal is required to read the password
```
**Fix**: Configure passwordless sudo before running:
```bash
echo "$USER ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/$USER
```

---

## 2. NVIDIA Container Toolkit apt source returns HTML
**Problem**: `00_install_prerequisites.sh` uses a distribution-specific URL:
```
https://nvidia.github.io/libnvidia-container/${distribution}/libnvidia-container.list
```
For Ubuntu 24.04, `${distribution}` = `ubuntu24.04`. This URL returns an HTML error page instead of a `.list` file, breaking apt:
```
E: Type '<!doctype' is not known on line 1 in source list
```
**Fix**: Use the stable URL instead. After the script fails at step 3, manually run:
```bash
sudo rm -f /etc/apt/sources.list.d/nvidia-container-toolkit.list

curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | \
  sudo gpg --batch --yes --dearmor \
  -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg

curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | \
  sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | \
  sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list

sudo apt-get update -qq && sudo apt-get install -y nvidia-container-toolkit
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker
```
Also note: `gpg --dearmor` requires `--batch --yes` when there is no TTY.

---

## 3. Upstream repo no longer has a docker/ directory
**Problem**: `scripts/02_docker_setup.sh` and `setup_and_run.sh` assume:
```
GR00T-WholeBodyControl/docker/run_docker.sh
```
This path no longer exists. The project dropped Isaac Sim + Docker in favor of a MuJoCo-based simulation.

**Fix**: Use the current entry points instead:
- MuJoCo physics sim only: `gear_sonic/scripts/run_sim_loop.py`
- Standalone sim + policy (recommended): `decoupled_wbc/sim2mujoco/scripts/run_mujoco_gear_wbc.py`

---

## 4. Git LFS files not downloaded after plain `git clone` + `git lfs pull`
**Problem**: After cloning, ONNX model files remain as 4KB pointer stubs rather than the real models:
```
4.0K  policy/GR00T-WholeBodyControl-Balance.onnx   ← pointer, not real model
```
**Fix**: Use fetch + checkout:
```bash
cd ~/Projects/GR00T-WholeBodyControl
git lfs fetch origin --recent
git lfs checkout
```
This downloads ~956MB of LFS objects.

---

## 5. Stale ONNX model filenames in robot config yaml
**Problem**: `g1_gear_wbc.yaml` references old model filenames that no longer exist:
```yaml
policy_path: "policy/ft92.onnx"
walk_policy_path: "policy/ft109.onnx"
```
The actual LFS-tracked files have different names.

**Fix**: Update to the correct filenames (see Step 4 in [setup-notes.md](setup-notes.md)).

---

## 6. Missing Python packages in install_mujoco_sim.sh
**Problem**: `install_mujoco_sim.sh` installs `gear_sonic[sim]` but the standalone WBC runner also needs `onnxruntime` (for direct ONNX policy loading) and `pynput` (for keyboard control). These are not listed as dependencies.

**Fix**:
```bash
source .venv_sim/bin/activate
uv pip install onnxruntime pynput
```

---

## 7. `$DISPLAY` not set — X connection fails
**Problem**: In some shell environments (e.g., running via tool without inherited env), `$DISPLAY` is empty. Both `pynput` and the MuJoCo viewer fail:
```
ImportError: failed to acquire X connection: Bad display name ""
```
**Fix**: Explicitly set `DISPLAY` before running:
```bash
DISPLAY=:1 python decoupled_wbc/sim2mujoco/scripts/run_mujoco_gear_wbc.py
```
Check your X server number with `ls /tmp/.X11-unix`.

---

## 8. run_mujoco_gear_wbc.py uses module-level global CONFIG_PATH
**Problem**: The `load_config()` method references `CONFIG_PATH` as a global variable that is only set inside the `if __name__ == "__main__":` block. Importing the module in another script causes a `NameError`.

**Workaround**: Always run as a script directly — never import it as a module.
