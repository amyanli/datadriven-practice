with base as (
select LOWER(team_name) as team_name, svc_name, count(alloc_id) as cnt,
count(svc_name) over(partition by lower(team_name)) as svc_count 
from cost_allocs 
where svc_name not in ('SQS', 'EC2')
group by 1,2
)

select a.team_name, a.svc_name, cnt, svc_count
  from (
  select *, rank() over(partition by team_name order by cnt desc, svc_name) as rnk from base 
  ) a
  join (select lower(team_name) as team_name, count(1) as allocation from cost_allocs group by 1 
  having count(1) > 10
  ) as alloc on a.team_name = alloc.team_name
  where rnk = 1
