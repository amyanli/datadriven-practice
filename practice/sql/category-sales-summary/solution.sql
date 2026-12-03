select p.category, count(distinct p.product_id) as products_sold, sum(total_amount) as v
  from products p
  join transactions t on p.product_id = t.product_id
  where in_stock = 1
  group by 1 
  order by 3 desc
