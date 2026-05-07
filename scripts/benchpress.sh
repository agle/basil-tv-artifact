
eval $(opam env)

if [[ $JOBS ]]; then
  jobs=$JOBS
else
  jobs=$(nproc)
fi

jar=BASIL/out/assembly.dest/out.jar

mkdir -p out/cntlm-axiom out/cntlm-ackermann

java -jar $jar -i basilbench/cntlm-noduk/cntlm-noduk.gtirb --lifter  --pc assert --trim-early --simplify-tv out/cntlm-axiom/ --simplify-tv-effects axiom
java -jar $jar -i basilbench/cntlm-noduk/cntlm-noduk.gtirb --lifter  --pc assert --trim-early --simplify-tv out/cntlm-ackermann/ --simplify-tv-effects ackermann

# this pass unsupported by the axiom and uf encodings as we have to line up the params
# for call effects
rm -f out/cntlm-axiom/*Parameters*
rm -f out/cntlm-ackermann/*Parameters*

opam exec -- benchpress run -j$jobs -c  scripts/benchpressconf.sexp --task goodsolvers --csv out/ackermann.csv --progress
opam exec -- benchpress run -j$jobs -c  scripts/benchpressconf.sexp --task axiom --csv out/axiom.csv --progress

gunzip out/ackermann.csv.gz
gunzip out/axiom.csv.gz

python3 plots/plotsovlercomparisoncactus.py out/ackermann.csv out/axiom.csv \
  --label 'tvsanity=Optim.' --label 'nospeculative=Incr.' --label 'cvc5quf=Batch'

. env/bin/activate && python scripts/plot.py



