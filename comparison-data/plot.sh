#!/usr/bin/env bash

python3 plots/plotsovlercomparisoncactus.py comparison-data/bitwuzla.csv comparison-data/nospeculative.csv  comparison-data/axiom.csv \
  --exclude 'default_bitwuzla' \
  --label 'patched_bitwuzla=Optim.' --label 'nospeculative=Incr.' --label 'axiom=Batch'

