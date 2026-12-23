select date(session_start) as session_date,
count(1) as total_sessions,
count(distinct user_id) as unique_users
 from user_sessions
 group by 1
 order by 1
