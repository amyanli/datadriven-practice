select ad_campaign, sum(clicked) as total_clicks,
max(revenue) as max_impression_revenue
from ad_impressions 
group by 1 
having sum(clicked) >= 1
order by 2 desc
