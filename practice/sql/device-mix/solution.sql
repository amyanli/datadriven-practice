select device_type, os_name, count(1) as device_count
from devices
where browser is not null
group by 1,2
having count(1) >= 3
