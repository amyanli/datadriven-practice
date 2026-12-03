select trigger as author, branch, count(1) as build_count
from ci_builds
group by 1,2
order by 1,2
