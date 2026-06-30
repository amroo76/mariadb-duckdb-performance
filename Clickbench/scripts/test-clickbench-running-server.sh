#check /var/lib/mysql/hits.parquet and if not copy  from https://datasets.clickhouse.com/hits_compatible/hits.parquet
[ ! -f /var/lib/mysql/hits.parquet ] && cp /test-data/hits.parquet /var/lib/mysql/ || echo "File already exists"
sleep 10
cd ../mariadb-duckdb
#query settings
mariadb -e "source query-settings.sql;"
#start monitor
./start-all-monitor.sh
sleep 20
# start the test
cd /test-data/clones/ClickBench/mariadb-duck
./benchmark.sh
sleep 30
#stop monitor
cd /test-data/click-bench-test/jemalloc
./stop-all-monitor.sh
du -sh /home/mysql/duckdb_tmp



