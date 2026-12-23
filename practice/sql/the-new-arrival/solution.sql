with firstsale as (
select product_id, min(transaction_date) as firstsaledate
from transactions 
group by 1 
),
newproducts as (
select f.product_id,p.product_name, p.category,firstsaledate 
from firstsale f 
join products p on f.product_id = p.product_id
where firstsaledate >=  current_date - INTERVAL '9 month'
),
categorysale as (
select p.category, t.transaction_date, t.total_amount
  from products p 
  join transactions t on p.product_id = t.product_id
),
final as (
 select 
   n.product_id, n.product_name,n.category,
 SUM(CASE
            WHEN c.transaction_date < n.firstsaledate
            THEN c.total_amount
            ELSE 0
        END) AS pre_entry_sales,

SUM(CASE
            WHEN c.transaction_date >= n.firstsaledate
            THEN c.total_amount
            ELSE 0
        END) AS post_entry_sales
FROM newproducts n
left join categorysale c on n.category = c.category 
       AND c.transaction_date >= n.firstsaledate - INTERVAL '30 days'
       AND c.transaction_date < n.firstsaledate + INTERVAL '30 days'
group by 1,2, 3
) 


select product_name, category,
round(pre_entry_sales, 2) as pre_entry_sales,
round(post_entry_sales, 2) as post_entry_sales,
    CASE
        WHEN pre_entry_sales = 0 AND post_entry_sales = 0
            THEN 0.00
        WHEN pre_entry_sales = 0
            THEN 100.00
        ELSE ROUND(
            (post_entry_sales - pre_entry_sales)
            * 100.0 / pre_entry_sales,
            2
        )
    END AS pct_change
  from final 
order by 1
