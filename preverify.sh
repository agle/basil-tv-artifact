#!/bin/bash

source ./dockercmd.sh
CONT="$(./start-container.sh)"
$DOCKER exec -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" $CONT bash scripts/run.sh basilbench/conds/conds.gtirb
$DOCKER cp  $CONT:/home/opam/out/ ./out
