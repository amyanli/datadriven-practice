-- select * from cloud_costs where year(bill_date) = 2022



select year(bill_date) as fiscal_year, sum(amount) as total_spend,
count(distinct svc_name) as service_count
  from cloud_costs
group by 1 
order by 1
