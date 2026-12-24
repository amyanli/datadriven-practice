select year(start_at) as run_year, count(1) as failed_runs 
from data_pipes
where lower(status) = 'failed' 
and start_at is not null and dur_secs is not null
group by 1 
order by 1
