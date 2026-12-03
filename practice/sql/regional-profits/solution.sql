select region, sum(profit) as total_profit,
count(order_id) as order_count
  from orders 
WHERE REGION is not null
group by 1 
order by 2 desc
