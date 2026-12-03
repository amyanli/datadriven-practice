with base as (
select user_id, count(session_id) as session_count 
from user_sessions 
group by 1
)

select session_count, count(user_id) as user_count
  from base 
  group by 1 
  order by 1
