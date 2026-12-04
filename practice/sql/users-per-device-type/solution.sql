select d.device_type, count(distinct u.user_id) as user_count
  from user_sessions u 
  left join devices d on u.device_id = d.device_id
  group by 1
