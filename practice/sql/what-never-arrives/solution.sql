select pipe_name, sum(rows_in -rows_out) as records_dropped
from data_pipes
where lower(status) = 'success'
group by 1 
order by 2 desc
