select svc_name, max(amount) as max_amount 
from cloud_costs
where svc_name not in (select distinct svc_name from cloud_costs where region like 'ap%' )
and lower(provider) in ('aws', 'gcp')
group by 1 
having avg(amount) >= 800
