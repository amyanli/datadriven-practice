with base as (
select u.user_id, u.username, sum(total_amount) as lifetime_spend
  from users u 
  join transactions t on u.user_id = t.user_id 
  group by 1,2
)


select user_id, username, lifetime_spend
  from (
  select *, rank() over(order by lifetime_spend desc) as rnk
  from base 
  ) a
  where rnk < 11
