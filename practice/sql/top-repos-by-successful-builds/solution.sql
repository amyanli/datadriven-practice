select repo_name, sum(if(status = 'success', 1, 0)) as success_count 
from ci_builds
group by 1 
order by 2 desc
