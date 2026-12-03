with base as (
select p.product_name, count(t.transaction_id) as order_count, sum(t.quantity) as units_sold
  from products  p
  join transactions t on p.product_id = t.product_id
  group by 1
)
select product_name, order_count, units_sold
  from (
  select product_name, order_count, units_sold, dense_rank() over(order by units_sold desc) as rnk
  from base 
  ) a
where rnk = 1
