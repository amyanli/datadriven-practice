select 
  lower(trim(author)) as author, count(1) as commit_count, count(distinct repo_name) as repo_count
from repo_commits 
where   message is not null
group by 1 
having count(1) >= 24
order by 1
