select coalesce(ack_by, 'unassigned') as responder, count(1) as alert_count
from alert_events 
group by 1
