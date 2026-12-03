with base as (
select lower(team_name) as team_name, period,sum(amount) as monthly_cost
 from cost_allocs
 group by 1,2)
 
 select team_name, monthly_cost
 from ( select *,  
 rank() over(partition by team_name order by monthly_cost desc)  as rnk
 from base 
 )  a
 where rnk < 4
