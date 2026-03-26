select
*
FROM 
    {{ ref('bronze_sales')}}
Where 
    gross-amount < 0 AND net_amount < 0