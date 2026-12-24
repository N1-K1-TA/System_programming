#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d ./test.XXXXXXXX)
trap 'rm -f -- "$tmp/in2" "$tmp/in5" "$tmp/out2" "$tmp/out5"; rmdir "$tmp"' EXIT
printf abcdefghij > "$tmp/in2"
printf 123456789 > "$tmp/in5"
timeout 10 ./task1.out <<EOF
task2 $tmp/in2 $tmp/out2 3
task5 $tmp/in5 $tmp/out5 5 4
exit
EOF
printf cfi | cmp - "$tmp/out2"
printf 564738291 | cmp - "$tmp/out5"
result=$(timeout 10 ./task2.out)
echo "$result"
for label in 'Most common digit' 'Fifth after minimum' '0.75 quantile' 'Prime count'; do
    grep -Fq "$label:" <<< "$result"
done
echo 'Lab 7 OK'
