#!/bin/bash

source ./dockercmd.sh

$DOCKER build . -t ghcr.io/uq-pac/basil-tv-artifact:latest
$DOCKER save -o basil-tv-artifact-image.tar ghcr.io/uq-pac/basil-tv-artifact:latest
