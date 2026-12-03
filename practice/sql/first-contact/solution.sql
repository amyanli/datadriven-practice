with base as (
select user_id,call_id, REGEXP_REPLACE(trim(endpoint), '/+$','') as endpoint,
TRUNC(latency) AS latency_ms, call_time
from api_calls
)
select endpoint, round(avg(latency_ms)) as avg_initial_call_latency
  from (
select *, 
row_number() over(partition by endpoint, user_id order by call_time,call_id) as rnk
 from base
 ) a 
 where rnk = 1
 group by 1 
 order by 2 desc
