with base as (

select ad_campaign,impression_id, date(impression_time) as impression_date, 
min(date(impression_time)) over(partition by ad_campaign) as first_date,
max(date(impression_time)) over(partition by ad_campaign) as last_date
from ad_impressions
)
, cntbase as (
select ad_campaign, count(1) as total_imp, 
count(if(impression_date = first_date, impression_id, null)) as firstdayimp,
count(if(impression_date  = last_date, impression_id, null)) as lastdayimp
from base
group by 1 
)

select ad_campaign, firstdayimp*100.0/total_imp as first_day_pct,
lastdayimp*100.0/total_imp as last_day_pct
from cntbase
