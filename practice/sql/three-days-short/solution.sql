select 
  user_id, count(1) as total_views 
from page_views 
where 
  -- date(viewed_at) >= date_sub('2025-12-28', interval 29 day)
-- and 
year(viewed_at) = 2025
and
date(viewed_at) <= date('2025-12-28')
group by 1
