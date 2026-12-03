with base as (
select u.user_id, u.account_status, coalesce(s.spent,0)  + coalesce(r.revenue,0) as totalamount
  from users u
  left join (
  select user_id, sum(total_amount) as spent from transactions group by 1 )
 s on s.user_id = u.user_id
  left join (
  select user_id, sum(revenue) as revenue from ad_impressions group by 1 
 ) r on r.user_id = u.user_id
) 

select account_status, avg(totalamount ) as avg_total_value
from base 
group by 1 
order by 1
