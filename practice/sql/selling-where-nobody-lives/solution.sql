select distinct region from orders where status in ('Shipped', 'Completed') 
and region is not null
and profit > 1200
