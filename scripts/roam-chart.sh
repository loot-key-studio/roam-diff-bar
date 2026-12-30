#!/usr/bin/env sh
set -eu
prev=""
for f in ${1:-logs/*.ping}; do
  val=$(awk '{s+=$1;n++} END{print (n>0)?int(s/n):0}' "$f")
  [ "$val" = "$prev" ] && continue
  prev="$val"
  bar=$(awk -v n="$val" 'BEGIN{for(i=0;i<n && i<40;i++) printf "#"}')
  printf '%s %3d %s\n' "$f" "$val" "$bar"
done