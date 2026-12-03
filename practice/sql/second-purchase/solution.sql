with base as (
select user_id, transaction_id ,total_amount, transaction_date, 
row_number() over(partition by user_id order by transaction_date) as rnk
from transactions 
)


select user_id, total_amount, transaction_date
from base 
where rnk = 2
