#!/bin/bash


file="$1"
ofile="$2"

timeout=300000
size=$(stat -c "%s" "$file")
#start=$(date +%s.%N)
#outcome=$(cvc5 --tlimit $timeout "$file" 2>/dev/null)
#status=$?
#end=$(date +%s.%N)
#runtime=$(echo "$end - $start" | bc)

#outcome=$(echo "$outcome" | head -n 1)  # Simplify: use only first line
hard_timeout="30m"

simp_start=$(date +%s.%N)
simp_outcome=$(timeout $hard_timeout tv-sanity --timeout $timeout "$file")
simp_end=$(date +%s.%N)
simp_runtime=$(echo "$simp_end - $simp_start" | bc)

echo "$simp_outcome"

flock  -w 1 -x "lockfile" echo "$file,$size,$simp_outcome,$simp_runtime" | tee -a $ofile
