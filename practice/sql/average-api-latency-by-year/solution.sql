select year(call_time) as call_year, endpoint, avg(latency) as avg_latency
 from api_calls
group by 1,2
order by 1 ,2
