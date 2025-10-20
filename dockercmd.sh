#!/bin/bash


if which -s docker ; then
  DOCKER="docker"
else
  if which -s podman; then
    DOCKER="podman"
  else
    echo "could not find docker or podman: set DOCKER environment variable manually"
    exit 1
  fi
fi

export $DOCKER
