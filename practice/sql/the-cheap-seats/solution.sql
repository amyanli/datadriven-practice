with base as (
select svc_name, sum(amount) as total_spend
  from cloud_costs 
  where date_format(bill_date, '%Y-%m') = '2026-05'
  group by 1 
)
  
select svc_name, total_spend
  from (
  select *, ntile(4) over(order by total_spend) as rnk
  from base
  ) a
  where rnk = 1
  order by 2
