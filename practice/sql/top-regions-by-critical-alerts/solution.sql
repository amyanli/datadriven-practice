select 
  s.region, 
count(if(lower(severity) = 'critical', alert_id, null)) as critical_count 
from alert_events a 
join svc_health s on s.svc_name = a.svc_name
group by 1 
having count(if(lower(severity) = 'critical', alert_id, null)) > 0
order by 2 desc
limit 5
