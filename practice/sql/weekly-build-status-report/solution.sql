with base as (
select *, 
CAST(strftime('%w', built_at) AS INTEGER) AS weekdaynumber
from ci_builds
where year(built_at)= 2026
) 
select 
  week_start, success_count,failed_count, canceled_count
from (
select 
  -- status, built_at, 
-- date_sub(built_at, interval weekdaynumber day) as sundaydate 
 DATE(built_at, '-' || weekdaynumber || ' days') AS week_start, 
 sum(if(status = 'success',1,0)) as success_count,
  sum(if(status = 'failed',1,0)) as failed_count,
   sum(if(status = 'canceled',1,0)) as canceled_count
from base 
group by 1 
) a
where success_count > 0 or failed_count > 0 or canceled_count > 0

order by 1
