select user_id, sum(total_amount) as lifetime_spend,
count(distinct transaction_id) as tx_count
 from transactions 
where total_amount > 0
group by 1 
having count(distinct transaction_id)  >= 13
order by 2 desc, 3 desc
