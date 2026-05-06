#!/bin/bash


odir=$1
mkdir -p $odir

time bash scripts/run.sh basilbench/9base-6/cat/cat.gtirb $odir
time bash scripts/run.sh basilbench/9base-6/strings/strings.gtirb $odir
time bash scripts/run.sh basilbench/9base-6/date/date.gtirb $odir
time bash scripts/run.sh basilbench/gzip/gzip_O0.gtirb $odir
time bash scripts/run.sh basilbench/cntlm-noduk/cntlm-noduk_O0.gtirb $odir
time bash scripts/run.sh basilbench/cntlm-noduk/cntlm-noduk.gtirb $odir
time bash scripts/run.sh basilbench/gzip/gzip.gtirb $odir



tblproc out/basilbench*/

bash scripts/pc-tracking.sh


#time bash scripts/runsmoke.sh basilbench/cntlm-noduk/cntlm-noduk.gtirb
#tblproc out/basilbench*/
