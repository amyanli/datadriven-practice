select category, sum(amount) as total_amount,
count(1) as line_items, sum(amount)/count(1) as avg_cost_per_item
 from cost_allocs
where acct_id is not null
group by 1 
order by 2 desc
