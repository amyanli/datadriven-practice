select 
  count(distinct t.user_id) as active_users_with_transactions
  from transactions t
  join users u on u.user_id = t.user_id
  where year(transaction_date) = 2026 
  and month(transaction_date) = 4 
and account_status = 'active'
