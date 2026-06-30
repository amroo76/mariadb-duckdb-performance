pkill mariadb
sync
sleep 20
rm -rf /primary/data/*
   cd /test-data/repl-build/mariadb-11.4.13-linux-x86_64
   sudo bin/mariadb-install-db --user=mysql --datadir=/primary/data --plugin-maturity=alpha
   sleep 10
   sudo sbin/mariadbd --defaults-file=/test-data/repl-build/duckdb-prim.cnf --plugin-maturity=alpha --basedir=/test-data/repl-build/mariadb-11.4.13-linux-x86_64  --datadir=/primary/data --plugin-dir=/test-data/repl-build/mariadb-11.4.13-linux-x86_64/lib/mysql/plugin --user=mysql --log-error=/primary/data/hz-duckdb-bench.err --user=mysql --socket=/primary/data/mysql.sock --port=3306 &
   sleep 10
    /test-data/repl-build/mariadb-11.4.13-linux-x86_64/bin/mariadb --socket=/primary/data/mysql.sock -e "source /test-data/repl-build/users-prim.sql;FLUSH PRIVILEGES;FLUSH TABLES WITH READ LOCK; SHOW MASTER STATUS;"
   /test-data/repl-build/mariadb-11.4.13-linux-x86_64/bin/mariadb-dump --socket=/primary/data/mysql.sock --all-databases --master-data=2 > /tmp/master_dump.sql
   cd /test-data/repl-build
