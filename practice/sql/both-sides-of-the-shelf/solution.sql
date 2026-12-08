-- select * from api_tokens
with base as (
select at.owner_id, u.username,at.scope
from api_tokens at
join users u on at.owner_id = u.user_id
where at.scope in ('read', 'write')
)

-- select * from base 

select owner_id, username--,count(distinct scope) 
from base 
group by 1,2
having count(distinct scope) = 2
