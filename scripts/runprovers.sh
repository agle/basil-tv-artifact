
oname=$1


if [[ $JOBS ]]; then
  jobs=$JOBS
else
  jobs=2
fi

export SOLVER

odir="$oname/$2.csv"
echo "Running verification...$odir with $jobs parallel solvers"
echo "file,sizebytes,outcome,time" | tee $odir
find $oname -type f -name '*.smt2' -print0 | xargs -0  -P $jobs -I% bash scripts/runcvc5.sh % $odir

