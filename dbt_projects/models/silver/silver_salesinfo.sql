
with bronze_sales as 
(
    select 
        sales_id,
        product_sk ,
        customer_sk,
        gross_amount,
        payment_method, , 
        {{multiply ('unit','price')}} as quantity
    from 
        {{ref ('bronze_sales')}}
)

bronze_products as 
(
    select 
        product_sk,
        product_category
    from
        {{ref('bronze_product')}}
)


customer as(
    select
        customer_sk,
        gender
    from
        {{ref}}

)


select 
    sales.sales_id
join
    products on sale.product_sk = products.product_sk
join
    customer on sales.customer_sk = customer.customer_sk

select
    vategory,
    gender,
    sum(gross_amount) as total_sales
from joined_query