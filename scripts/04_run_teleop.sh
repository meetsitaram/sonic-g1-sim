#!/usr/bin/env bash
# 04_run_teleop.sh
# Launches the teleoperation policy loop (run in a second terminal inside the container)
# Requires run_g1_control_loop.py to already be running
set -euo pipefail

HAND_DEVICE="${1:-pico}"
BODY_DEVICE="${2:-pico}"

echo "=== SONIC G1 Sim — Starting Teleoperation ==="
echo "  Hand device: ${HAND_DEVICE}"
echo "  Body device: ${BODY_DEVICE}"
echo ""
echo "Make sure the control loop (03_run_sim.sh) is already running!"
echo ""

python gr00t_wbc/control/main/teleop/run_teleop_policy_loop.py \
    --hand_control_device="$HAND_DEVICE" \
    --body_control_device="$BODY_DEVICE" \
    "${@:3}"
