with base as (
select svc_name, lower(status) as status, deploy_at, lower(author) as author,
lead(lower(status)) over(partition by lower(author) order by deploy_at) as next_status
  from deploy_logs 
  )
  -- select * from base 
  select svc_name, count(1) as recovery_count, count(distinct author) as engineer_count 
  from base 
  where status = 'rolled_back'
  and next_status = 'success'
  group by 1
