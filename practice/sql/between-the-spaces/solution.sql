select msg_id, 
len(trim(content)) - len(trim(replace(content, ' ', ''))) + 1 as word_count
 from chat_msgs
