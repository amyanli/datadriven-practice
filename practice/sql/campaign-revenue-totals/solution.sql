select ad_campaign,sum(revenue) as total_revenue
from ad_impressions
group by 1
