with base as (
select svc_name, lower(severity) as severity, 
status,
count(alert_id) as alert_cnt,
count(if(ack_by is null, alert_id, null)) as unacked_count
from alert_events
group by 1,2,3

)

select svc_name, sum(alert_cnt) as total_alerts, 
sum(if(severity = 'critical', alert_cnt, 0)) as critical_count,
sum(if(severity = 'high', alert_cnt, 0)) as high_count,
sum(unacked_count) as unacked_count,
round(sum(alert_cnt)*1.0/count(distinct status), 2) as avg_per_status
from base
group by 1 
order by 2 desc, 1
