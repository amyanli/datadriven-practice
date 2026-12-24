select team_name, sum(amount) as total_cost
from cost_allocs
group by 1 
order by 2 desc
