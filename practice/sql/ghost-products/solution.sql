select product_name from (
select *, t.product_id as transaction_product_id
from products p 
left join (select distinct product_id from transactions ) t on p.product_id = t.product_id
) a 
where transaction_product_id is null
order by 1
