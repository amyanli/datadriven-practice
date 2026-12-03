select svc_name, lower(severity) as severity, count(1) as alert_count
from alert_events
group by 1,2
order by 3 desc
