with base as (
select p.product_id,p.product_name, p.category, t.total_amount
  from products p 
  join transactions t on p.product_id = t.product_id 
)

select a.product_name, product_avg, category_avg
  from (
  select category, product_name, avg(total_amount) as product_avg from base group by 1,2 
  ) a 
  left join (
  select category, avg(total_amount) category_avg from base group by 1 
    ) b on a.category = b.category
  where product_avg > category_avg
