select year(bill_date) as year, sum(amount) as total_spend 
from cloud_costs
group by 1 
order by 1
