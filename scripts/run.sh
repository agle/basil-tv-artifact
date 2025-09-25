
#!/bin/bash

i=$1
oname=$(echo "$i" | sed  -E 's/[\.-\/]/_/g')
jar=BASIL/out/assembly.dest/out.jar:

java -jar $jar -i $i --lifter --trim-early --simplify-tv boop --simplify-tv-dryrun  2>&1 | tee "output-$oname"
