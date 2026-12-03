with base as (
select *, 
lead(call_time) over(partition by user_id, endpoint order by call_time) as nextcall_time
from api_calls
where err_msg is not null
) 
select user_id,endpoint, count(distinct call_id) as retry_count
from (
select call_id, user_id, endpoint, 
timestampdiff(minute, call_time, nextcall_time) as minute_diff
from base 
where timestampdiff(minute, call_time, nextcall_time) <= 5
) a 
group by 1 ,2
order by 3 desc, 1, 2
