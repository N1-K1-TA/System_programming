#!/bin/bash
set -eu
cd "$(dirname "$0")"
fasm lab6.asm lab6.o
gcc -no-pie -Wl,-z,noexecstack lab6.o -o lab6.out -lncurses
exec ./lab6.out
