select svc_name,
round(count(if(lower(status) in ('rolled_back', 'failed'), log_id, null))*100.0
/count(if(lower(status) <> 'in_progress', log_id, null)), 2) as failure_pct,
round(sum(if(lower(status)  in ('rolled_back', 'failed'), dur_secs, 0))*100.0/sum(dur_secs), 2) as failure_time_pct
from deploy_logs
group by 1 
order by 1 

-- select * from deploy_logs where svc_name = 'analytics'
