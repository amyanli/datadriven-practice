select ad_campaign, count(1) as impressions, sum(revenue)*1.0/count(1) as avg_revenue_per_impression
  from ad_impressions 
group by 1 
order by 3 desc
