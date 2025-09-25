
#!/bin/bash

i=$1
oname=$(echo "$i" | sed  -E 's/[\.-\/]/_/g')

java -jar out/assembly.dest/out.jar -i $i --lifter --trim-early --simplify-tv boop --simplify-tv-dryrun  2>&1 | tee "output-$oname"
