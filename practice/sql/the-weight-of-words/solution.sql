select trim(lower(author)) as author, repo_name,
round(avg(length(trim(message))),2) as avg_msg_len,count(commit_Id) as commit_count,
round(avg(added),2) as avg_lines_added
 from repo_commits
 where message is not null
 group by 1,2
 having count(commit_Id) > 2
 order by 3 desc
