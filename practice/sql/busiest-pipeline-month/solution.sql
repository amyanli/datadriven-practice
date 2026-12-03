select date_format(start_at,'%m') as month, count(distinct pipe_id) as pipeline_runs 
from data_pipes
where dur_secs is not null
group by 1 
order by 2 desc
limit 1
