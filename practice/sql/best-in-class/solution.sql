with base as (
select category, product_name, sum(total_amount) as product_revenue
from products p
join transactions t on p.product_id = t.product_id
group by 1,2
)

select category, product_name, product_revenue
  from (
  select *, rank() over(partition by category order by product_revenue desc) as rnk
  from base 
  ) a
  where rnk = 1
