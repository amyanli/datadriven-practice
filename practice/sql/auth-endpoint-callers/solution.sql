select a.user_id, u.username, u.email, a.call_id, a.endpoint
  from api_calls a
  join users u on a.user_id = u.user_id
  where a.endpoint like '%auth%'
  order by 1, 4
