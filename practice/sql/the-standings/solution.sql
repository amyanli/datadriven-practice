with base as (
select category, sum(total_amount) as total_revenue, sum(quantity) as total_units 
  from products p
  join transactions t on p.product_id = t.product_id
  group by 1
  )
  
  select *, rank() over(order by total_units desc ) as position
    from base 
order by 4
