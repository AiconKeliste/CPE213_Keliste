#!/bin/bash
N=${1:-5}

for i in $(seq 1 "$N"); do
  echo "Launching node$i"
  incus launch images:ubuntu/24.04 node$i
done

for i in $(seq 1 "$N"); do
  while [ -z "$(incus list "^node$i\$" -c 4 -f csv)" ]; do
    sleep 2
  done
done

printf "%-10s %s\n" NAME IPV4
for i in $(seq 1 "$N"); do
  incus list "^node$i\$" -c n4 -f csv | awk -F'[, ]' '{printf "%-10s %s\n", $1, $2}'
done
