select count(1) as fail_count from dq_checks
where lower(rule) = 'not_null'
and passed = 0
