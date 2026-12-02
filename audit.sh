#!/usr/bin/env bash

set -euo pipefail

usage() {
  echo "Usage: $0 <directory> [--threshold <size>]"
  exit 1
}

THRESHOLD="100M"
DIR="."

while [[ $# -gt 0 ]]; do
  case $1 in
    --threshold) THRESHOLD="$2"; shift 2 ;;
    *) DIR="$1"; shift ;;
  esac
done

if [[ ! -d "$DIR" ]]; then
  echo "Error: Directory $DIR not found."
  exit 1
fi

echo "Checking $DIR..."

find "$DIR" -type f -size +"$THRESHOLD" -exec echo "[!] Large file found: {} ($(du -sh "{}" | cut -f1))" \;

echo "Audit complete."
exit 0