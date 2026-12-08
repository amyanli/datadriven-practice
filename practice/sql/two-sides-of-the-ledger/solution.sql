with base as (
select coalesce(ca.region,cc.region) as region, 
coalesce(ca.event_date,cc.event_date) as event_date,
floor(coalesce(ca.amount,0)) - floor(coalesce(cc.amt,0)) as amt 
  from 
    (
  select region,period as event_date, sum(TRUNC(amount)) as amount
  from cost_allocs
  group by 1,2
  ) ca 
  full join (
  select region, date_format(bill_date,'%Y-%m') as event_date,
  sum(TRUNC(amount)) as amt from cloud_costs 
  group by 1,2
  )cc 
  on cc.region = ca.region and cc.event_date = ca.event_date 
  order by ca.region, ca.event_date
)
select *,
sum(amt) over(partition by region order by event_date) as running_balance
from base
order by 1, 2
