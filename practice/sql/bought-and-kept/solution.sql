select u.username, count(t.transaction_id) as purchase_count,
sum(total_amount) as total_spent
  from users u
  join transactions t on u.user_id = t.user_id
  where t.total_amount > 0
  group by u.user_id
  having count(t.transaction_id) > 12
  order by 3 desc
