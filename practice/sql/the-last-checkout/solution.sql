with base as (
select transaction_date, user_id, count(transaction_id) as purchase_count
from transactions
group by 1,2
)

select transaction_date, user_id, purchase_count
  from (
  select *, rank() over(partition by user_id order by transaction_date desc ) as rnk
  from base 
  ) a 
  where rnk = 1
  order by 1
