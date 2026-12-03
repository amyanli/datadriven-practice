select author, count(distinct env_name) as env_count 
from (
select lower(author) as author,
lower(env_name) as env_name 
 from deploy_logs 
 where lower(env_name) in ('dev', 'staging', 'production')
 ) a 
 group by 1 
 having count(distinct env_name)  >= 2
