select avg(sessioncnt) as avg_sessions_per_user from
(
select user_id, count(distinct session_id) sessioncnt 
from user_sessions
group by 1) a
