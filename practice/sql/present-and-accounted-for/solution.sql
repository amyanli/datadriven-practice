with base as (
select p.product_name, 
sum(
  coalesce(
    if(p.category = 'Electronics',t.total_amount,0)
  ,0)
) as electronics_total
  from products p
  left join transactions t on p.product_id = t.product_id
  group by 1 
)
  
select *from base order by 2 desc
