
#!/bin/bash

i=$1
#oname=$2
oname="out-$(echo "$i" | sed  -E 's/[\.-\/]//g')"
pwd
jar=BASIL/out/assembly.dest/out.jar

mkdir -p $oname

java -jar $jar -i $i --lifter --pc keep --trim-early --simplify-tv $oname 2>&1 | tee $oname/output
