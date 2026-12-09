-- select * from devices 
select date(session_start) as session_date,count(distinct user_id) as user_count
  from user_sessions us 
  join devices d on us.device_id = d.device_id
where device_type in ('desktop', 'tablet', 'smart_tv')
  group by 1 
  order by 1
