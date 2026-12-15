select *, dense_rank() over(order by avg_latency desc) as position
from (
select endpoint, count(1) as call_count,
avg(latency) as avg_latency 
  from api_calls
  group by 1 
  ) a 
  order by 4
