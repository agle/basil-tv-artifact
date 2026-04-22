#!/bin/bash

podman build . --platform linux/arm64 -t ghcr.io/uq-pac/basil-tv-artifact:arm
