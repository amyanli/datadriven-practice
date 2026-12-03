with purchase_base as (
select 
  i.ad_campaign, count(distinct i.user_id) as conversions 
from ad_impressions i
join transactions t on i.user_id =t.user_id
where i.clicked = 1 and datediff(transaction_date, impression_time) <= 7
and transaction_date >= impression_time
and t.product_id is not null
group by 1 
),
campaign_base as (
select ad_campaign, count(user_id) as impressions, 
count((if(clicked = 1, user_id, null))) as clicks, 
count(distinct if(clicked = 1, user_id, null)) as user_clicks, 
 round(count((if(clicked = 1, user_id, null)))*100.0/count(user_id),2) as ctr_pct
from  ad_impressions
group by 1 
having count((if (clicked = 1, user_id, null))) >= 4
  )
select 
cb.ad_campaign, cb.impressions, 
cb.clicks, cb.ctr_pct, coalesce(conversions, 0) as conversions,
conversions*100.0/user_clicks as conversion_rate_pct
 from campaign_base cb
left join purchase_base pb on cb.ad_campaign = pb.ad_campaign
