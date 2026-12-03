with base as (
select svc_name, deploy_at, lead(deploy_at) over(partition by svc_name order by deploy_at) as next_deploy_at
  from deploy_logs 
  where dur_secs is not null
  -- and svc_name = 'analytics'
  )
  
  select svc_name, ROUND(
        AVG(
            EXTRACT(EPOCH FROM (next_deploy_at - deploy_at)) / 86400
        )::numeric,
        3
    ) AS avg_gap_days
  from base
  group by 1 
  order by 1
