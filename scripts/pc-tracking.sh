#!/bin/bash

SUCC=$(grep 'pc-tracking' out/*-output.il | grep 'assert true' | wc -l)
FAIL=$(grep 'pc-tracking' out/*-output.il | grep 'assert false' | wc -l)
TOTAL=$(grep 'pc-tracking' out/*-output.il  | wc -l)


echo "CFG assertions:"
echo "simplified to true / simplified to false / total"
printf "%s               / %s                / %s \n" $SUCC $FAIL $TOTAL
