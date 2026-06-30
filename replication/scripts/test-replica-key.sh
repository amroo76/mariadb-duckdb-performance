cd /var/log/Easy
nohup /etc/STATsrv/bin/EasySTAT.sh /var/log/Easy 10 8 "key tests when sql-thread ON" "hz-duckdb-bench" duckdb /apps/ADMIN/BatchLOAD ""  /var/tmp/log &
cd /test-data/repl-build
./start-all-monitor.sh
sleep 30
echo "stating test `date`"
mariadb --socket=/secondary/data/mysql.sock -e "start  replica sql_thread; show replica status \G" ;

