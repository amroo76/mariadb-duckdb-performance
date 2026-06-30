./stop-top-monitor.sh
./stop-sql-monitor.sh
cd /var/log/Easy
kill `cat .EasySTAT.pid`
cd /test-data/repl-build
