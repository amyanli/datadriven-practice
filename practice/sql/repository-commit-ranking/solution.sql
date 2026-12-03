select repo_name, total_added, dense_rank() over(order by total_added desc) as rank
from (
select repo_name, sum(added) as total_added
from repo_commits 
group by 1 
) a
