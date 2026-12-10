with recursive base as (
select min(user_id) as user_id from employees 
union all
  select user_id + 1 as user_id 
  from  base 
  where user_id < (select max(user_id) from employees)
  
)
select b.user_id as mission_user_id 
from base b
left join (select distinct user_id from employees) em 
on b.user_id = em.user_id
where em.user_id is null
order by 1
