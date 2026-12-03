with base as (
select date_format(session_start, '%Y-%m') as month, user_id, count(session_id) as sessioncnt 
from user_sessions  
where session_start >= date_sub('2026-09-12', interval 2 year )
and session_start <= '2026-09-12'
group by 1,2
having count(distinct session_id) > 1
),
activeusers as (
select date_format(session_start, '%Y-%m') as month, count(Distinct user_id) as active_users 
from user_sessions 
where date_format(session_start, '%Y-%m') in (select distinct month from base)
group by 1 
)

select us.month, b.active_users, us.avg_duration_sec
from (
select date_format(session_start, '%Y-%m') as month, avg(session_duration_sec) as avg_duration_sec
from user_sessions 
group by 1 
) us
join activeusers b on us.month = b.month
