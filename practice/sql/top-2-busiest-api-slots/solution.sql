with base as (select status, 
case 
when cast((substr(call_time, 12,2)) as int) between 0 and 11 then 'Morning'
when cast((substr(call_time, 12,2)) as int) between 12 and 15 then 'Early Afternoon'
else 'Late Afternoon' end as time_segment,
sum(if(err_msg is not null, 1, 0)) as failures 
 from api_calls
 group by 1,2
)
select 
  status, time_segment, failures as call_count
from ( select *, dense_rank() over(order by failures desc) as rnk
from base
) a 
where rnk < 4
