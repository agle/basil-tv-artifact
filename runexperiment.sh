#!/bin/bash

source ./dockercmd.sh
CONT="$(./start-container.sh)"
$DOCKER exec -e JOBS="$JOBS" $CONT bash scripts/runnow.sh
$DOCKER cp  $CONT:/home/opam/out ./results
