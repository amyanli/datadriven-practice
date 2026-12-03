with lifetime as (
select mdl_name, round(avg(accuracy),2) as avg_acc 
from ml_models 
where accuracy is not null and train_at is not null
group by 1 
),
modelversion as (
select mdl_name, model_id, round(accuracy,2) as accuracy,
rank() over(partition by mdl_name order by train_at desc, model_id desc) as rnk
from ml_models 
where accuracy is not null and train_at is not null
),
earlierversion as (
select mdl_name, round(avg(accuracy),2) as avg_acc_pre 
  from ml_models 
  where model_id not in (select model_id from modelversion where rnk = 1 )
  and accuracy is not null and train_at is not null
  group by 1 
)
  select l.mdl_name, 
 avg_acc as avg_lifetime_accuracy,
   latest.accuracy as latest_accuracy,
  round(latest.accuracy - e.avg_acc_pre,2) as difference
    from lifetime l
    left join (
select * from modelversion where rnk = 1 ) latest on l.mdl_name = latest.mdl_name
left join earlierversion e on e.mdl_name = l.mdl_name
