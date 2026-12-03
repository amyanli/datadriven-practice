with base as (
select svc_name, year(checked) as checkyear, date_format(checked,'%Y-%m') as checkmonth,
count(1) as check_count
from svc_health
where lower(status) <> 'healthy'
group by 1, 2, 3
)
,
checkyears as (
select svc_name ,checkyear,check_count, 
dense_rank() over(partition by svc_name order by check_count desc ) as rnk
from (
  select svc_name,checkyear, sum(check_count) as check_count 
  from base 
  group by 1 ,2
  ) a
)

select cy.svc_name, cy.checkyear, cy.check_count, cm.checkmonth as last_trouble_month
  from checkyears cy 
  left join (
  select svc_name, checkyear, max(checkmonth) as checkmonth from base group by 1,2
  ) cm on cy.svc_name = cm.svc_name and cy.checkyear = cm.checkyear
  where cy.rnk = 1
