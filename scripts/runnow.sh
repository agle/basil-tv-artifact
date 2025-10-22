#!/bin/bash

bash scripts/run.sh basilbench/cntlm-noduk/cntlm-noduk.gtirb
bash scripts/run.sh basilbench/cntlm-noduk/cntlm-noduk_O0.gtirb
bash scripts/run.sh basilbench/gzip/gzip.gtirb
bash scripts/run.sh basilbench/gzip/gzip_O0.gtirb
bash scripts/run.sh basilbench/gzip/gzip_O0.gtirb
bash scripts/run.sh basilbench/9base-6/strings/strings.gtirb
bash scripts/run.sh basilbench/9base-6/date/date.gtirb
bash scripts/run.sh basilbench/9base-6/cat/cat.gtirb

bash scripts/tables.sh
