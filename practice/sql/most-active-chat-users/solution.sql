with base as (
select sender_id, count(if(reply_to is not null, msg_id, null)) as reply_count
 from chat_msgs
 group by 1
) 
select dense_rank() over(order by reply_count desc) as standing,
sender_id, reply_count
 from base 
order by 1
