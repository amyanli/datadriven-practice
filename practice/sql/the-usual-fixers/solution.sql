select repo_name,
lower(author) as author,
count(DISTINCT COMMIT_ID) as fix_count
 from repo_commits 
 where lower(message) like 'fix %'
 group by 1,2
 order by 1,2
