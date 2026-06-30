#!/bin/bash

#clean duckdb
#rm -rf /tpch.db
#using /mnt/nvme2/tpch-sf1000.db downloaded from cli https://duckdb.org/docs/lts/core_extensions/tpch

#starting monitoring
./start-top-monitor.sh
./start-sql-monitor.sh

sleep 20
#checking variables already mem_limit and tmp set in .duckdbrc
duckdb /mnt/nvme2/tpch-sf1000.db -storage-version latest <<'SQL'
SELECT name, value, description FROM duckdb_settings() WHERE name LIKE '%memory%' or name like  'thread%' or name like  '%temp%' or name like  'preser%';
SQL

#sleep 20
duckdb /mnt/nvme2/tpch-sf1000.db -storage-version latest <<'SQL'
select count(*) from  region ;
select count(*) from  nation  ;
select count(*) from  supplier ;
select count(*) from  customer ;
select count(*) from  part ;
select count(*) from  partsupp ;
select count(*) from  orders ;
select count(*) from lineitem ;
SQL

echo "Cold queries start: $(date)"
./05_run_queries-cli.sh
echo "Cold queries end: $(date)"
sleep 20
./start-top-monitor.sh
./stop-sql-monitor.sh

