with framework as (

select  mdl_name ,   framework,
count(distinct version) as versioncnt, avg(accuracy) as avg_acc
from ml_models
group by 1,2
)
,
base as (
select *, rank() over(partition by mdl_name order by versioncnt desc, avg_acc desc) as rnk 
from framework
)
select mdl_name, framework, avg_acc 
from (
select *, dense_rank() over(order by avg_acc desc) as avgrank 
from base 
where rnk = 1 
) a
where avgrank < 4
