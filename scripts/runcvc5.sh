#!/bin/bash

eval $(opam env)

file="$1"
ofile="$2"

timeout=300000000
size=$(stat -f "%z" "$file")
#start=$(date +%s.%N)
#outcome=$(cvc5 --tlimit $timeout "$file" 2>/dev/null)
#status=$?
#end=$(date +%s.%N)
#runtime=$(echo "$end - $start" | bc)

#outcome=$(echo "$outcome" | head -n 1)  # Simplify: use only first line

if [[ $TIMEOUT ]]; then
  hard_timeout=$TIMEOUT
else
  hard_timeout="5m"
fi


simp_start=$(date +%s.%N)
simp_outcome=$(timeout $hard_timeout tv-sanity --fallback-batch "$file" | tail -n 1)
simp_end=$(date +%s.%N)
simp_runtime=$(echo "$simp_end - $simp_start" | bc)

pkill z3 || true
pkill cvc5 || true

flock  -w 1 -x "lockfile" echo "$file,$size,$simp_outcome,$simp_runtime" | tee -a $ofile
