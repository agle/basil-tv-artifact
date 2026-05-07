#!/bin/bash

set -x

source ./dockercmd.sh

if $DOCKER ps | grep 'basil-tv-artifact' -q; then
  $DOCKER ps | grep 'basil-tv-artifact' | cut -f1 -d' '
else
  if $DOCKER container list -a | grep 'basil-tv-artifact' -q ; then
    $DOCKER container start 'basil-tv-artifact' > /dev/null
    $DOCKER ps | grep 'basil-tv-artifact' | cut -f1 -d' '
  else
    $DOCKER run -d --pids-limit=-1 --name basil-tv-artifact ghcr.io/uq-pac/basil-tv-artifact:latest sleep infinity
  fi
fi

