select content_type, avg(watch_seconds) as avg_watch_time
  from content_items ci 
  join content_views cv on ci.content_id = cv.content_id
  group by 1 
  order by 1
