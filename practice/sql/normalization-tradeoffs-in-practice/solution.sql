with base as (
select p.product_id, p.category, p.price*t.quantity as revenue
  from products p
  join transactions t on p.product_id = t.product_id
)
select category, sum(revenue) as total_revenue
from base 
group by 1
