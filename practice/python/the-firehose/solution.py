def aggregate_events(events: list[dict], bucket_width: int) -> list[dict]:
  buckets = {}
  
  for event in events:
    value = event['value']
    timestamp = event['timestamp']
    
    start = (timestamp//bucket_width)*bucket_width 
    
    if start not in buckets:
      buckets[start] = {
        'count':0,
        'total':0,
        'bucket_start':start
        }
    
    buckets[start]['count'] += 1
    buckets[start]['total'] += value
  
  
  res = []
   
  for start in sorted(buckets):
    res.append(buckets[start])
  
  return res
      
  
