#!/bin/bash

source ./dockercmd.sh

if $DOCKER ps | grep 'basil-tv-artifact' -q; then
  $DOCKER ps | grep 'basil-tv-artifact' | cut -f1 -d' '
else
  $DOCKER run --replace -d --name basil-tv-artifact ghcr.io/uq-pac/basil-tv-artifact:latest sleep infinity
fi

