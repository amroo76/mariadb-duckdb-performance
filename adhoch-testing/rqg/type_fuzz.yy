# conf/optimizer/type_fuzz.yy

query:
    SELECT function_mix FROM C WHERE condition_mix ;

function_mix:
      DATE_ADD( col_datetime_not_null , INTERVAL col_int_not_null DAY_SECOND )
    | STR_TO_DATE( col_varchar_64_not_null , '"%Y-%m-%d %H:%i:%s"' )
    | SUBSTRING( col_char_255_not_null , 1 , col_int_not_null )
    | CONCAT( col_varchar_64_not_null , col_char_255_not_null )
    | DATEDIFF( col_datetime_not_null , NOW() )
    | REPLACE( col_text_not_null , 'a' , 'b' ) ;

condition_mix:
      col_datetime_not_null > '2026-01-01 00:00:00'
    | col_varchar_64_not_null LIKE CONCAT('%', col_char_255_not_null, '%')
    | YEAR(col_datetime_not_null) = 2026
    | col_int_not_null BETWEEN 0 AND 1000 ;
