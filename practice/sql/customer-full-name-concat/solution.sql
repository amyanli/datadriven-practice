select concat(c.first_name, ' ', c.last_name) as full_name,
c.customer_id, 
c.country
from customers c
order by 1, 2
