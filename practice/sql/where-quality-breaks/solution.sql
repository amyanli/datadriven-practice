select tbl_name, count(1) as failed_checks, count(distinct rule) as distinct_rules,
avg(fail_pct) as avg_fail_pct
 from dq_checks
 where passed = 0
 group by 1 
 having avg(fail_pct) > 30
 order by 4 desc
