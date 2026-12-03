with base as (
select product_name, price, rank() over(order by price desc) as rnk
from products
where in_stock = 1
and category = 'Electronics'

)

-- select * from products 
select product_name, price from base
where rnk < 6
order by rnk
