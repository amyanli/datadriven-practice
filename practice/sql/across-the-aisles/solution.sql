with base as (
select u.user_id, p.category
  from users u
  join transactions t on u.user_id = t.user_id
  join products p on t.product_id = p.product_id
  where t.total_amount < 500
  )
  
select user_id, count(distinct category) as category_count
from base 
group by 1 
having count(distinct category) > 1
order by 2 desc
