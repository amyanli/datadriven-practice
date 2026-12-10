select 
  category, date_format(transaction_date, '%Y-%m') as month,
  sum(total_amount) as total_revenue
from products p
join transactions t on p.product_id = t.product_id
group by 1 ,2
order by category, 2
