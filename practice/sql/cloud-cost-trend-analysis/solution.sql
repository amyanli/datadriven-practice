with base as (
select svc_name, bill_date, amount,
 lag(amount) over(partition by svc_name order by bill_date) as lastbill
from cloud_costs 

)
select svc_name, bill_date, amount, amount - lastbill as price_change
from base 
order by 1, 2
