#!/usr/bin/env bash

source env/bin/activate
python3 plots/summary.py results-logs/out/*/
