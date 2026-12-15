select u.username,count(distinct t.product_id) as distinct_products,
sum(total_amount) as total_spend
  from users u
  join transactions t on u.user_id = t.user_id
  group by 1
  having count(distinct product_id)  >= 6
