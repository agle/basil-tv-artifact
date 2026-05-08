
#!/bin/bash


i=$1
#oname=$2
oname="out/$(echo "$i" | sed  -E 's/[\.-\/]//g')"
mkdir -p $oname
jar=BASIL/basil.jar


if [[ $JOBS ]]; then
  jobs=$JOBS
else
  jobs=$(nproc)
fi

eval $(opam env)

time java -jar $jar -i $i --lifter --pc assert --vl log.tv-eval --trim-early --simplify-tv $oname --dump-il $oname 2>&1 | tee $oname/output

export PROVER=tv-sanity
bash scripts/runprovers.sh $oname "tv_veri_result.csv"

echo ""

source env/bin/activate
python3 plots/summary.py $oname

echo ""

bash scripts/pc-tracking.sh
