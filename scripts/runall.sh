#!/bin/bash


ls basilbench/*/*.gts -1 | grep -v 'ph7' | grep -v 'sqlite' | xargs -I % -n 1 -P 8 bash scripts/run.sh %

python3 scripts/torow.py header >> stats.csv
for i in out-*;
do 
  cat $i | python3 scripts/torow.py $i >> stats.csv
done



