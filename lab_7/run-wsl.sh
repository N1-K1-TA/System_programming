#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ $(uname -sm) != 'Linux x86_64' ]]; then
    echo 'Open Ubuntu WSL2 x86_64 in VS Code.' >&2
    exit 1
fi
for tool in fasm gcc ld python3; do
    command -v "$tool" >/dev/null || { echo "Missing $tool. See lab_7/README.md"; exit 1; }
done
bash lab_7/build.sh
bash lab_8/build.sh
echo 'Both labs built.'
bash lab_7/check.sh
timeout 240 /usr/bin/python3 lab_8/check.py
echo 'Both checks passed.'
