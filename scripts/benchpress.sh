
eval $(opam env)

if [[ $JOBS ]]; then
  jobs=$JOBS
else
  jobs=$(nproc)
fi

jar=BASIL/basil.jar

mkdir -p out/cntlm-axiom out/cntlm-ackermann

TASK="basilbench/cntlm-noduk/cntlm-noduk.gtirb"
#TASK="basilbench/9base-6/cat/cat.gtirb"

java -jar $jar -i $TASK --lifter  --pc assert --trim-early --simplify-tv out/cntlm-axiom/ --simplify-tv-effects axiom
java -jar $jar -i $TASK --lifter  --pc assert --trim-early --simplify-tv out/cntlm-ackermann/ --simplify-tv-effects ackermann

# this pass unsupported by the axiom and uf encodings as we have to line up the params
# for call effects
rm -f out/cntlm-axiom/*Parameters*
rm -f out/cntlm-ackermann/*Parameters*

TIMEOUT=10s JOBS=1 SOLVER=tv-sanity bash scripts/runprovers.sh out/cntlm-ackermann tvsanity
TIMEOUT=10s JOBS=1 SOLVER="tv-sanity --no-spec --disable-bw-patched" bash scripts/runprovers.sh out/cntlm-ackermann baseline
TIMEOUT=10s JOBS=1 SOLVER="cvc5 --force-logic UFBV" bash scripts/runprovers.sh out/cntlm-axiom axiom

#opam exec -- benchpress run -j$jobs -c  scripts/benchpressconf.sexp --task goodsolvers --csv out/ackermann.csv --progress
#opam exec -- benchpress run -j$jobs -c  scripts/benchpressconf.sexp --task axiom --csv out/axiom.csv --progress

python3 plots/plotsovlercomparisoncactus-regresult.py "out/cntlm-ackermann/tvsanity.csv=Optim." \
  "out/cntlm-ackermann/baseline.csv=Incr." \
  "out/cntlm-axiom/axiom.csv=Axiom"


echo "out/comparison_plot_cactus.pdf"

