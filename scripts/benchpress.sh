
eval $(opam env)

if [[ $JOBS ]]; then
  jobs=$JOBS
else
  jobs=$(nproc)
fi

jar=basil.jar

mkdir -p out/cntlm-uf out/cntlm-axiom out/cntlm-ackermann

#java -jar $jar -i basilbench/cntlm-noduk/cntlm-noduk.gtirb --lifter  --trim-early --simplify-tv out/cntlm-uf/ --simplify-tv-effects uf
#java -jar $jar -i basilbench/cntlm-noduk/cntlm-noduk.gtirb --lifter  --pc assert --trim-early --simplify-tv out/cntlm-ackermann/ --simplify-tv-effects ackermann
#java -jar $jar -i basilbench/cntlm-noduk/cntlm-noduk.gtirb --lifter  --pc assert --trim-early --simplify-tv out/cntlm-axiom/ --simplify-tv-effects axiom
#java -jar basil-old.jar -i basilbench/cntlm-noduk/cntlm-noduk.gtirb --lifter  --trim-early --simplify-tv out/cntlm-ackermann-inc/ --simplify-tv-effects ackermann

# this pass unsupported by the axiom and uf encodings as we have to line up the params
# for call effects
#rm -f out/cntlm-uf/*Parameters*
rm -f out/cntlm-axiom/*Parameters*
rm -f out/cntlm-ackermann/*Parameters*
rm -f out/cntlm-ackermann-inc/*Parameters*

opam exec -- benchpress run -j$jobs -c  scripts/benchpressconf.sexp --task axiom
#opam exec -- benchpress run -j$jobs -c  scripts/benchpressconf.sexp --task ackermannfallback --csv out/ackermann.csv
#opam exec -- benchpress run -j$jobs -c  scripts/benchpressconf.sexp --task ackermannincr --csv out/ackermann-inc.csv

#. env/bin/activate && python scripts/plot.py

