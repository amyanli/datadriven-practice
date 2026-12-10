select 
  reviewer,count(distinct repo_name) as repos_reviewed,
  count(merged) as merged_reviews,
  max(opened_at) as latest_review_opened
   from code_reviews 
where opened_at >='2025-01-01'
group by 1 
having count(merged) >= 1
