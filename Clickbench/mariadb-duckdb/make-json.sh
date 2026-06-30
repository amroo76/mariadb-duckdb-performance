#!/bin/bash

# This script converts the raw `result.csv` data from `benchmark.sh` into the
# final json format used by the benchmark dashboard.
#
# usage : ./make-json.sh <machine>
#
# example ./make-json.sh c6a.4xlarge # saves results/<YYYYMMDD>/c6a.4xlarge.json
#

MACHINE="48-core"
DATE=$(date -u +%Y-%m-%d)
YYYYMMDD=${DATE//-/}
mkdir -p "results/${YYYYMMDD}"
OUTPUT_FILE="results/${YYYYMMDD}/${MACHINE}.json"
SYSTEM_NAME="Mariad duckdb (Parquet, single)"


# Read the CSV and build the result array using sed
RESULT_ARRAY=$(awk -F, '{arr[$1]=arr[$1]","$3} END {for (i=1;i<=length(arr);i++) {gsub(/^,/, "", arr[i]); printf "        ["arr[i]"]"; if (i<length(arr)) printf ",\n"}}' result.csv)

# form the final JSON structure from the template
echo $OUTPUT_FILE
cat <<EOF > $OUTPUT_FILE
{
    "system": "$SYSTEM_NAME",
    "date": "$DATE",
    "machine": "$MACHINE",
    "cluster_size": 1,
    "proprietary": "no",
    "tuned": "no",
    "hardware": "cpu",
    "tags": ["C++","column-oriented","Mariadb","duckdb plugin"],
    "load_time": `awk -F' ' '/[Ll]oad time:/ {print $NF}' load.csv`,
    "data_size": `wc -c </var/lib/mysql/duckdb.db`,
    "result": [
        $RESULT_ARRAY
    ]
}
EOF
