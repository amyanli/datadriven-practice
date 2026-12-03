with base as (
  select max(duration_seconds) as maxduration
  from content_items
)
  
select
content_id, title, content_type, duration_seconds, creator_id,
publish_date, duration_seconds*1.0 as duration_decimal,
maxduration*1.0 - duration_seconds*1.0 as diff_from_longest
from content_items a 
left join base b on 1 = 1
