#!/bin/bash

set -x

source ./dockercmd.sh
CONT="$(./start-container.sh)"
time $DOCKER exec -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" $CONT bash scripts/run.sh basilbench/conds/conds.gtirb | tee -a preverify-output.log
$DOCKER cp  $CONT:/home/opam/out .
