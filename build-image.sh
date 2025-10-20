#!/bin/bash

source ./dockercmd.sh

$DOCKER build . -t ghcr.io/uq-pac/basil-tv-artifact:latest
