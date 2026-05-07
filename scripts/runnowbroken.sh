#!/bin/bash

time bash scripts/runbroken.sh basilbench/cntlm-noduk/cntlm-noduk.gtirb

tblproc $(ls out/basilbench*/ -d)

bash scripts/pc-tracking.sh
