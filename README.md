# SONIC for Unitree G1 — Simulation Quick Start

A minimal repo with all scripts needed to install and run [NVIDIA SONIC](https://github.com/NVlabs/GR00T-WholeBodyControl) (GR00T Whole-Body Control) for the **Unitree G1 humanoid** in simulation.

## Prerequisites

- Ubuntu 22.04
- NVIDIA GPU + recent drivers (≥ 535)
- Docker + NVIDIA Container Toolkit
- ~20 GB free disk space

## Quick Start

```bash
# 1. Install prerequisites (Docker, NVIDIA Container Toolkit, Git LFS)
./scripts/00_install_prerequisites.sh

# 2. Clone the GR00T-WholeBodyControl repo
./scripts/01_clone_repo.sh

# 3. Build/pull the Docker image and launch a container
./scripts/02_docker_setup.sh

# 4. (Inside the container) Run SONIC G1 in simulation
./scripts/03_run_sim.sh
```

Or do everything in one shot:

```bash
./setup_and_run.sh
```

## Keyboard Controls (Simulation)

| Key           | Action                  |
|---------------|-------------------------|
| `]`           | Activate policy         |
| `o`           | Deactivate policy       |
| `w` / `s`     | Forward / Backward      |
| `a` / `d`     | Strafe Left / Right     |
| `q` / `e`     | Rotate Left / Right     |
| `z`           | Zero navigation         |
| `1` / `2`     | Raise / Lower height    |
| `9`           | Release / Hold robot    |
| `Backspace`   | Reset in visualizer     |

## Teleoperation (Optional)

With the sim running, open another terminal inside the container:

```bash
./scripts/04_run_teleop.sh
```

## Project Structure

```
sonic-g1-sim/
├── README.md
├── setup_and_run.sh          # One-shot setup + launch
└── scripts/
    ├── 00_install_prerequisites.sh
    ├── 01_clone_repo.sh
    ├── 02_docker_setup.sh
    ├── 03_run_sim.sh
    └── 04_run_teleop.sh
```

## Troubleshooting

- **Docker GPU not detected**: Make sure `nvidia-container-toolkit` is installed and Docker is restarted.
- **Git LFS errors**: Run `git lfs install` and re-clone with `git lfs pull`.
- **Display issues in sim**: Ensure X11 forwarding is enabled or run with `--env DISPLAY=$DISPLAY`.

## References

- [GR00T-WholeBodyControl (GitHub)](https://github.com/NVlabs/GR00T-WholeBodyControl)
- [SONIC Paper (arXiv)](https://arxiv.org/abs/2511.07820)
- [Unitree G1 SDK Guide](https://support.unitree.com/home/en/G1_developer)
