#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
fasm task1.asm task1.o
gcc -no-pie -Wl,-z,noexecstack task1.o -o task1.out
fasm task2.asm task2.o
gcc -no-pie -Wl,-z,noexecstack task2.o -lm -o task2.out
