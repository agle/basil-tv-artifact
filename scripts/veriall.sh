#!/bin/bash

for i in out-*
do
  dir="$i"
  odir="$i/tv_veri_result.csv"
  find $dir -type f -name '*.smt2' -print0 | xargs -0 -n 1 -P 10 -I% bash scripts/runcvc5.sh % $odir
done

