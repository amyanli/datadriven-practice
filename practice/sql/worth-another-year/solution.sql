SELECT ad_campaign,sum(revenue) as total_revenue,
round(
count(if(year(impression_time) = 2025,impression_id,null))*1.0/count(1)
 , 2) as recent_share
  FROM ad_impressions 
  where year(impression_time) in (2024, 2025)
  group by 1 
  order by 1
