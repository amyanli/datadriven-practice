select ci.content_type, count(cv.view_id) as view_count
from content_items ci
join content_views cv on ci.content_id = cv.content_id
group by 1
