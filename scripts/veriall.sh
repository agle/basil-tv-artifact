#!/bin/bash

echo "file,sizebytes,outcome cvc,timecvc, outcome tactics,time tactics" | tee -a $odir

for i in $(cat torun.txt)
do
  dir="$i"
  odir="$i/tv_veri_result.csv"
  find $dir -type f -name '*.smt2' -print0 | xargs -0  -P 8 -I% bash scripts/runcvc5.sh % $odir
done

bash scripts/pc-tracking.sh

