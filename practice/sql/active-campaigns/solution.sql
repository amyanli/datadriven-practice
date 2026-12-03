select ad_campaign, count(1) as impressions, sum(revenue) as total_revenue,
round(count(if(clicked=1, impression_id, null))*100.0/count(1),1) as ctr
 from ad_impressions
 group by 1 
 having count(1) > 15
 order by 4 desc, 1
