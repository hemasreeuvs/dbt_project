 
--{{config (materialized = 'view' )}}
 
 
 select *
from dbt_tutorial_dev.source_dbt.fact_sales 
--from 
   -- {{source('source', 'fact_sales')}}