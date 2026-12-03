-- select * from event_data
with base as (
select user_id, event_id, event_type, 
row_number() over(partition by user_id order by event_timestamp) as rnk,
sum(if(event_type = 'purchase',1,0)) over(partition by user_Id) as purchase_count
from event_data
)
select user_id, purchase_count
from base
where rnk = 1 and event_type = 'page_view'
group by 1 
order by 2 desc
