select category,sum(total_amount) as total_revenue,
 count(transaction_id) as transaction_count, 
 sum(total_amount)*1.0/count(transaction_id) as avg_transaction_size
from products p
join transactions t on p.product_id = t.product_id
group by 1 
having sum(total_amount) > 12100
order by 2 desc
