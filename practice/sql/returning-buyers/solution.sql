with base as (
select user_id, transaction_date,
lead(transaction_date) over(partition by user_id order by transaction_date)
as nexttranc 
from 
  (select distinct user_id, transaction_date from transactions) 
a 
)

select user_id, transaction_date
from base 
where datediff(nexttranc, transaction_date) between 1 and 7
