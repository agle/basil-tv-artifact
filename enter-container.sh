#!/bin/bash

source ./dockercmd.sh
CONT="$(./start-container.sh)"
$DOCKER exec -it $CONT bash

