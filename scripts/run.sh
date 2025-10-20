
#!/bin/bash


i=$1
#oname=$2
oname="out-$(echo "$i" | sed  -E 's/[\.-\/]//g')"
mkdir -p $oname
jar=BASIL/out/assembly.dest/out.jar


time java -jar $jar -i $i --lifter --pc assert --trim-early --simplify-tv $oname --dump-il $oname 2>&1 | tee $oname/output
#
odir="$oname/tv_veri_result.csv"
echo "Running verification...$odir"
echo "file,sizebytes,outcome,time" | tee $odir
find $oname -type f -name '*.smt2' -print0 | xargs -0  -P 10 -I% bash scripts/runcvc5.sh % $odir
tblproc "$oname"
