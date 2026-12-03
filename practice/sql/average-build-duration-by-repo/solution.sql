select repo_name, avg(dur_secs) as avg_duration  
from ci_builds
group by 1
