select 
  count(if(t.user_id is null, u.user_id, null)) as no_order_count
from users u
left join (select distinct user_id from transactions ) t
on u.user_id = t.user_id
