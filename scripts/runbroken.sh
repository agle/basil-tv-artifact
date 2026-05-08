
#!/bin/bash

# run with broken dsa enabled
set -x

i=$1
#oname=$2
oname="out/smoke-$(echo "$i" | sed  -E 's/[\.-\/]//g')"
mkdir -p $oname
jar=BASIL/basil.jar


if [[ $JOBS ]]; then
  jobs=$JOBS
else
  jobs=$(nproc)
fi

eval $(opam env)

time java -jar $jar -i $i --simplify-tv-smoke --lifter --pc assert --trim-early --vl log.tv-eval --simplify-tv $oname --dump-il $oname 2>&1 | tee $oname/output

odir="$oname/tv_veri_result.csv"
echo "Running verification...$odir with $jobs parallel solvers"
echo "file,sizebytes,outcome,time" | tee $odir
find $oname -type f -name '*Perturb*.smt2' ! -name '*nop-*'  -print0  | xargs -0  -P $jobs -I% bash scripts/runcvc5.sh % $odir
tblproc "$oname"

export PROVER=tv-sanity
bash scripts/runprovers.sh $odir "tv_veri_result.csv"

bash scripts/pc-tracking.sh
