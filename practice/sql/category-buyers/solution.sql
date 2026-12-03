select p.category, count(distinct t. user_id) as unique_buyers, sum(total_amount) as total_revenue
  from transactions t
  join products p on t.product_id = p.product_id 
  group by 1
  having count(distinct t. user_id) >= 3
  order by 3 desc
