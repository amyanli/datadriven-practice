select env_name,count(1) as deploy_count
 from deploy_logs
 group by 1
