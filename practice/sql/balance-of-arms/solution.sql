with base as (
select exp_name, 
count(distinct(if (variant = 'holdout', user_id, null)))  as holdout_users, 
count(distinct(if (variant = 'control', user_id, null)))  as control_users, 
count(distinct(if (variant <> 'control', user_id, null)))  as treatment_users,
round(
count(distinct(if (variant <> 'control', user_id, null))) *1.0
/count(distinct(if (variant = 'control', user_id, null))), 3)
as treatment_to_control_ratio

from experiments  
group by 1
)

select exp_name, control_users, treatment_users,
case when control_users = holdout_users then null
else treatment_to_control_ratio end as treatment_to_control_ratio 
  from base
