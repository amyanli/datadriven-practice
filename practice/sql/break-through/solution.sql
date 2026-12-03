-- select * from ad_impressions 


select ad_campaign, 
round(sum(clicked)*100.0/count(1),2) as ctr_pct, sum(revenue) as total_revenue,
count(1) as impressions
from ad_impressions
group by 1 
having sum(clicked)*100.0/count(1) > 20
order by 2 desc
