select lower(trim(env_name)) as env_name,
count(1) as deploy_count,
avg(dur_secs) as avg_duration,
count(distinct lower(trim(svc_name))) as unique_services
from deploy_logs
group by 1 
order by 2 desc
