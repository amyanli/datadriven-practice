with base as (
select u.user_id, d.os_name, d.device_type, u.session_start
from user_sessions u
join devices d on u.device_id = d.device_id
) 
select user_id, os_name, device_type, session_start
from base 
where user_id in (
select user_id from base group by 1 having count(distinct device_type) > 1
)
order by 1
