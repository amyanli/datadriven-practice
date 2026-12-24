select user_id, avg(results_count) as avg_results
  from search_queries
  where user_id is not null
  group by 1
  order by 1
