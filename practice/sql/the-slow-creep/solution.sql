select  repo_name, year(built_at) as build_year, avg(dur_secs) as avg_duration
  from ci_builds 
  group by 1,2
  order by 3 desc
