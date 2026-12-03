select distinct u.username
  from users u 
  join transactions t on u.user_id = t.user_id
  join user_sessions us on u.user_id = us.user_id
  order by 1
