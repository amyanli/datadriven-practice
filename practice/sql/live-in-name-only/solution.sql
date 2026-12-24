select 
  mdl_name, count(1) as live_registrations
from ml_models
where status='deployed'
group by 1
