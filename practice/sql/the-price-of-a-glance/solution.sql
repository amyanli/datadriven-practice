select ad_campaign, sum(revenue) as total_revenue
 from ad_impressions 
 where year(impression_time) = 2026 
 group by 1
 order by 2 desc
