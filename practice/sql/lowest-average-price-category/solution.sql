select category, avg(price) as avg_price 
  from products 
  group by 1
order by avg_price
limit 1
