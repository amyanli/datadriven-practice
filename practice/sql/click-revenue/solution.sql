select ad_campaign, sum(revenue) as click_revenue from ad_impressions
where user_id is not null
and clicked = 1 
group by 1 
having sum(revenue) > 5
