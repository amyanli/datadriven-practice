select lower(page_url) as page_url, count(distinct session_id) as unique_sessions 
  from page_views p 
  join user_sessions u on p.user_id = u.user_id
  group by 1 
  order by 2 desc
