with base as (
select bill_date, svc_name, sum(amount) as total_spend 
from cloud_costs
where acct_id is not null
group by 1 ,2
) 
, svc_rank as (
select bill_date, svc_name, total_spend, 
rank() over(partition by bill_date order by total_spend desc) as rnk
from base 
),
final as (
select sr.bill_date, sr.svc_name as topsvctoday, sr.total_spend as topsvctoday_spend,
t.total_spend_today
from svc_rank sr
left join (
select bill_date, sum(total_spend) as total_spend_today 
from base group by 1 
) t on sr.bill_date = t.bill_date 
where rnk = 1 
) 
select *from (
select bill_date, 
lag(topsvctoday) over(order by bill_date) as svc_name,
round(lag(topsvctoday_spend) over(order by bill_date), 3) as total_amount,
round(lag(total_spend_today) over(order by bill_date),3) as prior_day_total
from final 
) a 
where svc_name is not null
