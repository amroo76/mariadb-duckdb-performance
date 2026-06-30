awk 'BEGIN { 
    FS="[ \t]+"; OFS="\t"; 
    tags="BASE_TABLE,HASH_TABLE,PARQUET_READER,CSV_READER,ORDER_BY,ART_INDEX,COLUMN_DATA,METADATA,OVERFLOW_STRINGS,IN_MEMORY_TABLE,ALLOCATOR,EXTENSION,TRANSACTION,EXTERNAL_FILE_CACHE,WINDOW,OBJECT_CACHE"; 
    n=split(tags, t_arr, ","); 
    for(i=1; i<=n; i++) valid_tags[t_arr[i]]=1;
    
    printf "time"; 
    for(i=1; i<=n; i++) printf "\t%s_mem\t%s_tmp", t_arr[i], t_arr[i]; 
    print "" 
} 
/^[A-Z][a-z]{2} [A-Z][a-z]{2}/ { 
    if (time) print_row(); 
    time=$0; 
    next 
} 
$1 in valid_tags { 
    mem[$1]=$2; 
    tmp[$1]=$3 
} 
END { 
    print_row() 
} 
function print_row() { 
    if (!time) return; 
    printf "%s", time; 
    for(i=1; i<=n; i++) printf "\t%s\t%s", (mem[t_arr[i]]?mem[t_arr[i]]:0), (tmp[t_arr[i]]?tmp[t_arr[i]]:0); 
    print ""; 
    delete mem; 
    delete tmp; 
}' memory*.log > tmp/output_metrics.tsv


#awk 'BEGIN {printf "%-20s %-8s %-8s %-8s %-8s %-6s %-5s\n", "TIMESTAMP", "PID", "VIRT", "RES", "SHR", "%CPU", "%MEM"} $3 == "2210730" {printf "%s %-9s %-8s %-8s %-8s %-8s %-6s %-5s\n", $1, $2, $3, $6, $7, $8, $(NF-3), $(NF-2)}' top* > tmp/top.tsv

grep -i mysql top_*.log | awk '{print $1 " " $2 "\t" $7 "\t" $8}' > tmp/top-mariadb.tsv

