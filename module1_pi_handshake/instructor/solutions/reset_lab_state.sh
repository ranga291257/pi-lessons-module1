#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="/home/ranga/projects/pi-lessons/module1_pi_handshake"

rm -f "${ROOT_DIR}/lab_equipment/health_check.py"
rm -f "${ROOT_DIR}/lab_equipment/report.txt"
rm -f "${ROOT_DIR}/lab_equipment/run_log.txt"

rm -f "${ROOT_DIR}/lab_alarm/alarm_review.py"
rm -f "${ROOT_DIR}/lab_alarm/summary.txt"
rm -f "${ROOT_DIR}/lab_alarm/run_log.txt"

echo "Lab state reset complete."
echo "Removed generated scripts and outputs from lab folders."
