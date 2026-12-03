select user_id, date_format(transaction_date, '%Y-%m') AS month, count(1) as transaction_count
from transactions
group by 1,2
order by 1,2
