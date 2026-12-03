select account_status, avg(total_amount) as avg_total_spending
from (
select u.user_id, account_status, sum(total_amount) as total_amount
from users u
join transactions t on u.user_id = t.user_id
group by 1,2
) a
group by 1
