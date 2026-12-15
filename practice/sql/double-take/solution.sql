with base as (
select tbl_name, col_name, count(1) as duplicate_count
from dq_checks
group by 1,2
having count(1) > 1
) 
select tbl_name, col_name, duplicate_count,
rank() over(order by duplicate_count desc) as dup_rank,
duplicate_count*100/total as pct_of_dups
  from base a
  left join 
    (select sum(duplicate_count) as total from base) b on 1=1
