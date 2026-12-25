#!/bin/sh
set -eu
log="${1:?gzipped log required}"
exp=$(gpg --list-keys --with-colons 2>/dev/null | awk -F: '$1=="pub"{print $7; exit}')
gzip -dc "$log" | awk -v e="${exp:-0}" '/\.woff2/{
  gsub(/"/, "", $7)
  printf "{\"asset\":\"%s\",\"gpg_exp\":%s}\n", $7, e
}'