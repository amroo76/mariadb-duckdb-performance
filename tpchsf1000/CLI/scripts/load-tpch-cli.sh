echo "Loading data start: $(date)"
start=$(date +%s.%N)
duckdb /tpch.db -storage-version latest <<'SQL'
COPY tpch.region FROM '/git/tpch/sf1000/region.tbl' (DELIMITER '|');
COPY tpch.nation FROM '/git/tpch/sf1000/nation.tbl' (DELIMITER '|');
COPY tpch.supplier FROM '/git/tpch/sf1000/supplier.tbl' (DELIMITER '|');
COPY tpch.customer FROM '/git/tpch/sf1000/customer.tbl' (DELIMITER '|');
COPY tpch.part FROM '/git/tpch/sf1000/part.tbl' (DELIMITER '|');
COPY tpch.partsupp FROM '/git/tpch/sf1000/partsupp.tbl' (DELIMITER '|');
COPY tpch.orders FROM '/git/tpch/sf1000/orders.tbl' (DELIMITER '|');
COPY tpch.lineitem FROM '/git/tpch/sf1000/lineitem.tbl' (DELIMITER '|');
SQL
end=$(date +%s.%N)
total=$(awk -v a="$total" -v s="$start" -v e="$end" 'BEGIN{print a+(e-s)}')
echo "Loading data end: $(date)"
duckdb /tpch.db -storage-version latest <<'SQL'
select count(*) from  region ;
select count(*) from  nation  ;
select count(*) from  supplier ;
select count(*) from  customer ;
select count(*) from  part ;
select count(*) from  partsupp ;
select count(*) from  orders ;
select count(*) from lineitem ;
SQL
