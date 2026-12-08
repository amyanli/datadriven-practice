with base as (
select   region, lower(provider) as provider,
round(sum(amount) /(count(distinct svc_name)),0) as cost_density
 from (select *,rank() over(order by bill_date desc) as rnk from cloud_costs ) a 
where a.rnk <> 1 
group by 1,2
)
select
  region, provider, cost_density
from (
select *, rank() over(partition by region order by cost_density) as ascrank, 
rank() over (partition by region order by cost_density desc) as desrank
  from base 
  ) a
  where ascrank = 1 or desrank = 1
  order by 1,2


-- select *,rank() over(order by bill_date desc) as rnk from cloud_costs
