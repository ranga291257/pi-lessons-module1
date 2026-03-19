#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="/home/ranga/projects/pi-lessons/module1_pi_handshake"

cp "${ROOT_DIR}/instructor/solutions/health_check.py" \
   "${ROOT_DIR}/lab_equipment/health_check.py"

cp "${ROOT_DIR}/instructor/solutions/alarm_review.py" \
   "${ROOT_DIR}/lab_alarm/alarm_review.py"

echo "Copied reference scripts into lab folders:"
echo "- lab_equipment/health_check.py"
echo "- lab_alarm/alarm_review.py"
