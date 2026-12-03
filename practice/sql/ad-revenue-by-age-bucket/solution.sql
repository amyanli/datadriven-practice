select age_bucket,sum(revenue) as total_revenue
  from users u 
  join ad_impressions a on u.user_id = a.user_id
  where u.age_bucket is not null
  group by 1 
  order by 2 desc
