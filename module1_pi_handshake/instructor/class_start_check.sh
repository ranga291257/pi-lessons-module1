#!/usr/bin/env bash
set -u

ROOT_DIR="/home/ranga/projects/pi-lessons/module1_pi_handshake"
EXIT_CODE=0

pass() {
  printf "[PASS] %s\n" "$1"
}

warn() {
  printf "[WARN] %s\n" "$1"
}

fail() {
  printf "[FAIL] %s\n" "$1"
  EXIT_CODE=1
}

check_cmd() {
  local cmd="$1"
  local label="$2"
  if command -v "$cmd" >/dev/null 2>&1; then
    pass "$label found: $(command -v "$cmd")"
  else
    fail "$label is missing"
  fi
}

check_file() {
  local path="$1"
  if [ -f "$path" ]; then
    pass "File exists: $path"
  else
    fail "Missing file: $path"
  fi
}

check_dir() {
  local path="$1"
  if [ -d "$path" ]; then
    pass "Directory exists: $path"
  else
    fail "Missing directory: $path"
  fi
}

echo "Module 1 class-start readiness check"
echo "Root: $ROOT_DIR"
echo

if [ -d "/mnt/c" ]; then
  pass "WSL-style mount detected (/mnt/c)"
else
  warn "WSL mount (/mnt/c) not detected (this may still be fine on native Linux)"
fi

check_cmd python3 "Python 3"
check_cmd node "Node.js"
check_cmd npm "npm"

if command -v python3 >/dev/null 2>&1; then
  pass "python3 version: $(python3 --version 2>&1)"
fi
if command -v node >/dev/null 2>&1; then
  pass "node version: $(node --version 2>&1)"
fi
if command -v npm >/dev/null 2>&1; then
  pass "npm version: $(npm --version 2>&1)"
fi

if npm list -g @mariozechner/pi-coding-agent --depth=0 >/dev/null 2>&1; then
  pass "Pi CLI is installed globally"
else
  fail "Pi CLI not detected globally. Install with: npm install -g @mariozechner/pi-coding-agent"
fi

if command -v ollama >/dev/null 2>&1; then
  if ollama list >/dev/null 2>&1; then
    pass "Ollama is reachable"
  else
    warn "Ollama command found, but service/model list not reachable"
  fi
else
  warn "Ollama not found (only needed if this class uses local Ollama backend)"
fi

check_dir "$ROOT_DIR"
check_dir "$ROOT_DIR/instructor"
check_dir "$ROOT_DIR/lab_equipment"
check_dir "$ROOT_DIR/lab_alarm"

check_file "$ROOT_DIR/lab_equipment/equipment.csv"
check_file "$ROOT_DIR/lab_equipment/AGENTS.md"
check_file "$ROOT_DIR/lab_alarm/events.csv"
check_file "$ROOT_DIR/lab_alarm/AGENTS.md"
check_file "$ROOT_DIR/instructor/solutions/health_check.py"
check_file "$ROOT_DIR/instructor/solutions/alarm_review.py"
check_file "$ROOT_DIR/run_module1_dryrun.sh"

echo
echo "Optional dry-run execution check"
if [ "${1:-}" = "--with-dryrun" ]; then
  if bash "$ROOT_DIR/run_module1_dryrun.sh" >/tmp/module1_dryrun.log 2>&1; then
    pass "Dry-run script completed successfully"
  else
    fail "Dry-run script failed. See /tmp/module1_dryrun.log"
  fi
else
  warn "Dry-run not executed. Run with: ./class_start_check.sh --with-dryrun"
fi

echo
if [ "$EXIT_CODE" -eq 0 ]; then
  echo "Overall result: READY"
else
  echo "Overall result: NOT READY (see FAIL lines)"
fi

exit "$EXIT_CODE"
