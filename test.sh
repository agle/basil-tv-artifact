#!/bin/bash

set -x


podman run ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/repro-from-logs.sh 

echo "run microtest "

export TASK=basilbench/conds/conds.gtirb ; time podman run -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" -v ./out:/home/opam/out:Z,U,rw -it  \
  ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/run.sh $TASK



echo "run one"

export TASK=basilbench/9base-6/cat/cat.gtirb
time podman run -e JOBS="2" -e TIMEOUT="1m" -v ./out:/home/opam/out:Z,U,rw -it  \
  ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/run.sh $TASK


echo "run everything"

time podman run -e JOBS=2 -e TIMEOUT=10s -v ./out:/home/opam/out:Z,U,rw -it ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/runnow.sh

echo "run comparison"

time podman run -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" -v ./out:/home/opam/out:Z,U,rw -it ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/benchpress.sh
open our/
