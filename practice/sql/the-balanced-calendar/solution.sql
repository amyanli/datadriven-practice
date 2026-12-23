select content_type,  count(1) as item_count
from content_items
group by 1 
order by 1
