query:
    SELECT json_expression FROM C WHERE json_condition ;

json_expression:
      JSON_VALUE( json_doc , json_path )
    | JSON_QUERY( json_doc , json_path )
    | JSON_TYPE( json_doc )
    | JSON_DEPTH( json_doc )
    | JSON_KEYS( json_doc , json_path )
    | JSON_EXTRACT( json_doc , json_path )
    | JSON_INSERT( json_doc , json_path , 'new_value' )
    | JSON_REPLACE( json_doc , json_path , 'replaced' ) ;

json_doc:
      col_text_null
    | '{"a": {"b": {"c": {"d": 1}}}}'           # Deep nesting
    | '{"tags": [1, 2, 3, 4, 5, 6, 7, 8, 9]}'    # Large array
    | '{"id": 1, "meta": null}'                  # Simple
    | 'INVALID_JSON_STRING' ;                    # Parser stress

json_path:
      '"$"'
    | '"$.a.b.c.d"'
    | '"$.tags[5]"'
    | '"$.nonexistent"'
    | '"$**"' ;                                  # Recursive descent

json_condition:
      JSON_VALID( col_text_null ) IS FALSE
    | JSON_CONTAINS( col_text_null , '1' , '"$.id"' )
    | JSON_SEARCH( col_text_null , 'one' , 'fuzz' ) IS NOT NULL ;
