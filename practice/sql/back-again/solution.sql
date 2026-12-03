with base as (
select u.username,count(t.transaction_id) as txn_count 
from users u
join transactions t on u.user_id = t.user_id
where total_amount > 0
group by 1 
)
select * from (
select *, dense_rank() over(order by txn_count desc) as tier
from base
) a 
where tier < 3 
order by 3,1
