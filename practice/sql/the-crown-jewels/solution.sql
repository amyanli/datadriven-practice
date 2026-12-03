with base as (
select p.product_id, p.product_name, 
-- sum(quantity*price) as total_revenue
sum(total_amount) as total_revenue
  from products p
  join transactions t on p.product_id = t.product_id
  group by 1 ,2
)
-- select * from transactions
select product_name, total_revenue 
from (
select *, rank() over(order by total_revenue desc) as rnk
from base 
) a 
where rnk < 6
 order by rnk   
-- select * from products
