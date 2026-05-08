#!/bin/bash

source ./dockercmd.sh

export HTTP_PROXY=http://127.0.0.1:3128

$DOCKER build . -t ghcr.io/uq-pac/basil-tv-artifact:latest
$DOCKER save -o basil-tv-artifact-image.tar ghcr.io/uq-pac/basil-tv-artifact:latest
