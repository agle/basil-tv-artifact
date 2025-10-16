
#!/bin/bash

i=$1
#oname=$2
oname="out-$(echo "$i" | sed  -E 's/[\.-\/]//g')"
pwd
jar=BASIL/out/assembly.dest/out.jar

mkdir -p $oname

java -jar $jar -i $i --lifter  --trim-early --simplify-tv $oname 2>&1 | tee $oname/output

#odir="$oname/tv_veri_result.csv"
#
#echo "Running verification...$odir"
#
#echo "file,sizebytes,outcome,time" | tee $odir
#
#find $oname -type f -name '*.smt2' -print0 | xargs -0  -P 8 -I% bash scripts/runcvc5.sh % $odir
#
#tblproc "$oname"
