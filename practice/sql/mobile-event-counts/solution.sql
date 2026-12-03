select event_type, count(1) as event_count from event_data
where tags like '%mobile%'
group by 1
