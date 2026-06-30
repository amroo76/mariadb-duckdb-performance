# conf/optimizer/json_fuzz.yy

query:
    SELECT json_expression FROM C WHERE json_condition ;

json_expression:
      JSON_VALUE( json_doc , json_path )
    | JSON_QUERY( json_doc , json_path )
    | JSON_EXISTS( json_doc , json_path )
    | JSON_COMPACT( json_doc )
    | JSON_LOOSE( json_doc )
    | JSON_DETAILED( json_doc )
    | JSON_LENGTH( json_doc , json_path )
    | JSON_TYPE( JSON_VALUE( json_doc , json_path ) )
    | JSON_MERGE_PATCH( json_doc , json_doc ) ;

json_doc:
      col_text_null
    | '{"id": 1, "meta": {"active": true, "tags": ["a","b"]}, "val": 100}'
    | '{"id": 2, "meta": null, "val": 450, "name": "MariaDB"}'
    | JSON_OBJECT( 'key1' , int_val , 'key2' , char_val ) ;

int_val: pk | col_int_null_key | 10 | NULL ;
char_val: col_varchar_64_null_key | 'test_string' ;

json_path:
      '"$"'
    | '"$.id"'
    | '"$.meta.active"'
    | '"$.meta.tags[0]"'
    | '"$.val"'
    | CONCAT('"$.' , col_varchar_64_null_key , '"') ;

json_condition:
      JSON_VALID( col_text_null )
    | JSON_EXISTS( col_text_null , '"$.id"' ) = 1
    | JSON_VALUE( col_text_null , '"$.val"' ) > 50 ;
