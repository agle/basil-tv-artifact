#!/bin/bash


python3 scripts/torow.py header | tee stats.csv
for i in out-*;
do 
  queries=$(ls $i/*.smt2 | wc -l)
  cat $i/output | python3 scripts/torow.py $i $queries  | tee -a stats.csv
done
