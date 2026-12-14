select reply_to as recipient_id,
msg_type, count(1) as msg_count
from chat_msgs 
where msg_type not in ('text', 'image')
and reply_to is not null
group by 1
