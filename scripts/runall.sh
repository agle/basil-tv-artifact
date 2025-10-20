#!/bin/bash


ls basilbench/*/*.gtirb -1 | grep -v 'ph7' | grep -v 'sqlite' | grep -v 'lua' | xargs -I % -n 1 -P 8 bash scripts/run.sh %




