with base as (
select user_id, count(session_id) as cnt from user_sessions group by 1 
) 
-- select * from base 
-- select avg(cnt) as avgcnt from base 
select user_id, cnt as total_sessions 
from ( 
  select user_id, cnt, rank() over(order by cnt desc, user_id) as rnk
  from base 
  where cnt > (select avg(cnt) as avgcnt from base )
) a
order by rnk
