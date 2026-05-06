
#!/bin/bash


i=$1
#oname=$2
oname="out/smoke-$(echo "$i" | sed  -E 's/[\.-\/]//g')"
mkdir -p $oname
jar=BASIL/out/assembly.dest/out.jar
#jar=/Users/uqamich4/Documents/programming/basil-tv-artifact/basil.jar
jar=/Users/uqamich4/Documents/programming/basil-tv-artifact/smoke.jar


if [[ $JOBS ]]; then
  jobs=$JOBS
else
  jobs=$(nproc)
fi

eval $(opam env)

time java -jar $jar -i $i --lifter --pc assert --vl log.tv-eval --trim-early --simplify-tv $oname --dump-il $oname 2>&1 --simplify-tv-smoke | tee $oname/output

odir="$oname/tv_veri_result.csv"
echo "Running verification...$odir with $jobs parallel solvers"
echo "file,sizebytes,outcome,time" | tee $odir
find $oname -type f -name '*.smt2' -print0 | xargs -0  -P $jobs -I% bash scripts/runcvc5.sh % $odir
tblproc "$oname"

bash scripts/pc-tracking.sh
