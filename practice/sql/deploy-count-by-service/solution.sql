select svc_name, count(1) as deploy_count
from deploy_logs
group by 1 
order by 2 desc
