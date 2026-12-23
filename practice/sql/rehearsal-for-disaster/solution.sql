-- select * from infra_nodes


select distinct region from infra_nodes 
-- where lower(status) = 'running'
order by 1
