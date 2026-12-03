select u.user_id, coalesce(b.event_type_count,0) as event_type_count
  from users u
  left join (
  select user_id, count (distinct event_type) as event_type_count 
  from event_data group by 1  
  ) b 
  on u.user_id = b.user_id
