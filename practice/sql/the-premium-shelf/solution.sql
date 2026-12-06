select p.product_id, lower(p.product_name) as product_name, sum(total_amount)*1.0/sum(quantity) as avg_unit_price
  from transactions t 
  join products p on p.product_id = t.product_id
  group by 1,2
  having sum(total_amount)*1.0/sum(quantity) >= 100 
  order by 1
