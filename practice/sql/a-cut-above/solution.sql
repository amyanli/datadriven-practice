with base as (
select category, avg(price) as category_avg_price
from products 
group by 1
)

select p.product_name, p.category, p.price, b.category_avg_price as avg_price
  from products p
  left join base b on p.category = b.category 
  where p.price > b.category_avg_price
