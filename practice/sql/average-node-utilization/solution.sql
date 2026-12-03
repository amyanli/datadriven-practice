-- select * from infra_nodes

select region, node_type, avg(cpu_pct) as avg_cpu_pct, avg(mem_pct) as avg_mem_pct
from infra_nodes
group by 1,2
