with base as (
select date_format(p.viewed_at, '%Y-%m-%d') as view_date,
count(view_id)/2 as half_total, 
count(if(u.account_status = 'inactive', view_id, null)) as inactive_views,
count(if(u.account_status = 'suspended', view_id, null)) as suspended_views
from page_views p
join users u on p.user_id = u.user_id
where u.account_status in ('active', 'inactive','suspended')
group by 1 
) 

select view_date,inactive_views,suspended_views
  from base 
  where suspended_views + inactive_views > half_total
  order by 1
