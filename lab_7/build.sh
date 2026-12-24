#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build() {
    fasm "$1.asm" "$2.o"
    ld -z noexecstack -o "$2.out" "$2.o"
}
build helpers/task2 file2
build helpers/task5 file5
build task2_beep task2_beep
build task1 task1
build task2 task2
fasm ../lab_6/lab6.asm lab6.o
gcc -no-pie -Wl,-z,noexecstack lab6.o -lncurses -ltinfo -o lab6.out
