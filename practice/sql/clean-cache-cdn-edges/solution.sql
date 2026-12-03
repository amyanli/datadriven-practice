select distinct req_path from cdn_logs
where status >= 400
