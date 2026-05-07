
#!/bin/bash


i=$1
#oname=$2
oname="out/$(echo "$i" | sed  -E 's/[\.-\/]//g')"
mkdir -p $oname
jar=BASIL/out/assembly.dest/out.jar


if [[ $JOBS ]]; then
  jobs=$JOBS
else
  jobs=$(nproc)
fi

eval $(opam env)

time java -jar $jar -i $i --lifter --pc assert --vl log.tv-eval --trim-early --simplify-tv $oname --dump-il $oname 2>&1 | tee $oname/output

odir="$oname/tv_veri_result.csv"
echo "Running verification...$odir with $jobs parallel solvers"
echo "file,sizebytes,outcome,time" | tee $odir
find $oname -type f -name '*.smt2' -print0 | xargs -0  -P $jobs -I% bash scripts/runcvc5.sh % $odir


echo ""

source env/bin/activate
python3 plots/summary.py $oname

echo ""

bash scripts/pc-tracking.sh
