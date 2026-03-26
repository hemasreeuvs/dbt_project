{ % test generic_non_negative(model,column) %}

select 
*
FROM
    {{ model}}
where 
    {{ column_name}} < 0 

{{}}