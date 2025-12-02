#!/usr/bin/env bash
# log_checker.sh - simple log summary
# Usage: ./log_checker.sh path/to/logfile

set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <log-file-path>" >&2
  exit 2
fi

LOGFILE="$1"

if [ ! -f "$LOGFILE" ]; then
  echo "Error: file '$LOGFILE' does not exist." >&2
  exit 1
fi

total_lines=$(wc -l < "$LOGFILE" | tr -d ' ')
info_lines=$(grep -c 'INFO' "$LOGFILE" || true)
warn_lines=$(grep -c 'WARN' "$LOGFILE" || true)
error_lines=$(grep -c 'ERROR' "$LOGFILE" || true)

echo "Total lines: $total_lines"
echo "INFO lines:  $info_lines"
echo "WARN lines:  $warn_lines"
echo "ERROR lines: $error_lines"
