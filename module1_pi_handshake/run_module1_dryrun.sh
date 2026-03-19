#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="/home/ranga/projects/pi-lessons/module1_pi_handshake"

echo "[1/4] Copying instructor solutions into lab folders..."
"${ROOT_DIR}/instructor/solutions/copy_solution_examples.sh"

echo "[2/4] Running equipment variant..."
(
  cd "${ROOT_DIR}/lab_equipment"
  python3 health_check.py
  ls -1 health_check.py report.txt run_log.txt >/dev/null
)

echo "[3/4] Running alarm variant..."
(
  cd "${ROOT_DIR}/lab_alarm"
  python3 alarm_review.py
  ls -1 alarm_review.py summary.txt run_log.txt >/dev/null
)

echo "[4/4] Dry run complete."
echo "Both lab variants executed and output files were generated."
