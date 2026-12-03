select status, count(distinct pod_id) as  pod_count  
from k8s_pods
where restarts = 0
group by 1 
order by 2 desc, 1
