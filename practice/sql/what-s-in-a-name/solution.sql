with base as (
select substr(trim(lower(username)),1,1) as initial,
count(user_id) as user_count
from users
group by 1 
) 

select initial,user_count, 
user_count*100.0/(select count(user_id) as total from users) as pct
from base a
order by 3 desc
