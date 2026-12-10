select creator_id,count(1) as piece_count
from content_items 
where creator_id is not null
group by 1 
having count(1) >=4 
order by 1
