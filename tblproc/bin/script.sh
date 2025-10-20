#!/bin/bash


TO=$(cat $1/tv_veri_result.csv | grep 'smt2' | sed -e 's/\.\/\(.*\)/\1/' | grep -v 'unsat' | cut -d'/' -f 2 | sed -e 's/\(.*\)-split.*/\1/' | sed -e 's/\(GuardCleanup\|CopyProp\|Parameters\|DSA\|AssumeCallPreserved\|simplifyCFG\)-\(.*\)/\2/' | sort | uniq)
TON=$(cat $1/tv_veri_result.csv | grep 'smt2' |  sed -e 's/\.\/\(.*\)/\1/' |   grep -v 'unsat' | cut -d'/' -f 2 | sed -e 's/\(.*\)-split.*/\1/' | sed -e 's/\(GuardCleanup\|CopyProp\|Parameters\|DSA\|AssumeCallPreserved\|simplifyCFG\)-\(.*\)/\2/' | sort | uniq | wc -l)
TOT=$(cat $1/tv_veri_result.csv | grep 'smt2' |  sed -e 's/\.\/\(.*\)/\1/'  | cut -d'/' -f 2 | sed -e 's/\(.*\)-split.*/\1/' | sed -e 's/\(GuardCleanup\|CopyProp\|Parameters\|DSA\|AssumeCallPreserved\|simplifyCFG\)-\(.*\)/\2/' | sort | uniq | wc -l)

#echo "timeout:"
#echo $TO
echo "$TON / $TOT"

