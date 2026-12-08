select count(distinct if(v.user_id is not null, v.user_id, null)) *100/count(distinct u.user_id ) as viewer_pct
  from users u
  left join content_views v on u.user_id = v.user_id
