select ad_campaign,
count(distinct ae.alert_id) as alert_count,
count(distinct if(ae.status = 'resolved', alert_id, null)) as resolved_count
 from alert_events ae
 join ad_impressions ai on date(ae.fired_at) = date(ai.impression_time)
 and hour(ae.fired_at) = hour(ai.impression_time)
group by 1
