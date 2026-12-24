select department,
  count(if (metric_value is not null, metric_id, null)) as valid_readings,
min(metric_value) as min_metric,
max(metric_value) as max_metric,
avg(metric_value) as avg_metric,
max(metric_value) - min(metric_value) as spread
 from employee_metrics 
group by 1
