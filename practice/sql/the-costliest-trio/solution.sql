select 
    p1.product_name || ',' ||
    p2.product_name || ',' ||
    p3.product_name AS combo,
p1.price + p2.price+ p3.price as total_cost
from products p1
join products p2 on p1.product_name < p2.product_name
join products p3 on p2.product_name < p3.product_name
where p1.price is not null
and p2.price is not null
and p3.price is not null
order by 2, 1
limit 100
