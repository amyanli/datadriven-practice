with base as (
select account_status,
case when email is not null then 'has email' 
else 'no email' end as email_status,
count(user_id) as user_count
  from users 
  group by 1,2
  )
  
  select b.account_status, b.email_status, b.user_count,
  round(b.user_count*100.0/t.total, 1) as pct
  from base b
  left join (select  count(user_id) as total from users) t
  on 1=1
