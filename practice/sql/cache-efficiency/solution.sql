select edge_loc, count(1) as request_count, round(sum(cache_hit)*100.0/count(1),2) as hit_pct,
round(min(total),2) as over_hit_pct
 from cdn_logs a
 left join (select sum(cache_hit)*100.0/count(1) as total from cdn_logs) b on 1=1
 group by 1 
 order by 3 desc
