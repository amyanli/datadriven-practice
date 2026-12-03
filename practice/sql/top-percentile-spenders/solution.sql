with base as (
select user_id, sum(total_amount) as total_amount
from transactions 
where transaction_date >= current_date - interval '90 day'
group by 1 
),
ranked as (
select *,
ntile(3) over(order by total_amount desc, user_id) as rnk 
from base 
)

select user_id, total_amount
from ranked
where rnk = 1 
order by 2 desc
