with base as (
select product_id, min(total_amount) as minamount from transactions 
group by 1 
)
select product_id, minamount as base_price
  from base 
  where minamount > (select avg(minamount) as avgamount from base)
