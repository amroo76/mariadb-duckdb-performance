#!/bin/bash
# Thin shim — actual flow is in lib/benchmark-common.sh.
#export BENCH_DOWNLOAD_SCRIPT="download-hits-parquet-single" to download and test
export BENCH_DOWNLOAD_SCRIPT=""
export BENCH_DURABLE="yes"
export BENCH_RESTARTABLE="no"
#export BENCH_CONCURRENT_CONNECTIONS=5
#export BENCH_CONCURRENT_DURATION=10
#export BENCH_TRIES=1
export machine="48-core-ubuntu24"
export PASSWORD=""

../lib/benchmark-common.sh
./make-json.sh
