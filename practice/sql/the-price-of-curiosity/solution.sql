select u.username, sum(a.revenue) as total_revenue
from users u 
join ad_impressions a on u.user_id = a.user_id
where a.clicked = 1 
group by 1 
order by 2 desc
