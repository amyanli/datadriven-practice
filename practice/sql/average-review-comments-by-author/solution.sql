select c.author as author,avg(comments) as avg_comments, 
min(commit_at) as earliest_commit     
from code_reviews c
join repo_commits r on  c.author =  r.author
group by 1 
order by 1
