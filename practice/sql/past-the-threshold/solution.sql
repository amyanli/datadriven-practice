select user_id, count(distinct session_id) as session_count
from user_sessions
group by 1 
having count(distinct session_id) > 3
