#!/bin/bash

time bash scripts/run.sh basilbench/cntlm-noduk/cntlm-noduk.gtirb
time bash scripts/run.sh basilbench/9base-6/cat/cat.gtirb
time bash scripts/run.sh basilbench/9base-6/strings/strings.gtirb
time bash scripts/run.sh basilbench/9base-6/date/date.gtirb
time bash scripts/run.sh basilbench/gzip/gzip_O0.gtirb
time bash scripts/run.sh basilbench/gzip/gzip.gtirb
time bash scripts/run.sh basilbench/cntlm-noduk/cntlm-noduk_O0.gtirb

source env/bin/activate
python3 plots/summary.py out/basilbench*/ 

bash scripts/pc-tracking.sh
