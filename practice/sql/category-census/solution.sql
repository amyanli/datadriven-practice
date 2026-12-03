select category, count(distinct product_id) as product_count 
  from products 
  where rating >= 4
  group by 1 
  having count(distinct product_id) > 4
  order by 2 desc
