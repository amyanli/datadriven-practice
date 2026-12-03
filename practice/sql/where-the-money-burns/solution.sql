select svc_name from (
select svc_name ,avg(amount) as avgvalue
from cloud_costs
group by 1 
) a
 where avgvalue > (select avg(amount) as overall from cloud_costs)
