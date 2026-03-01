#!/usr/bin/env bash
# 03_run_sim.sh
# Launches the SONIC G1 control loop in simulation mode
# Run this INSIDE the Docker container
set -euo pipefail

echo "=== SONIC G1 Sim — Starting Simulation ==="
echo ""
echo "Controls:"
echo "  ]         Activate policy"
echo "  o         Deactivate policy"
echo "  w/s       Forward / Backward"
echo "  a/d       Strafe Left / Right"
echo "  q/e       Rotate Left / Right"
echo "  z         Zero navigation"
echo "  1/2       Raise / Lower height"
echo "  9         Release / Hold robot"
echo "  Backspace Reset in visualizer"
echo ""

python gr00t_wbc/control/main/teleop/run_g1_control_loop.py "$@"
