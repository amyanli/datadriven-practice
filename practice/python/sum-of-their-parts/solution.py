def pivot_events(events: list[dict]) -> list[dict]:
  # Each event: {'user_id': str, 'event_type': str, 'amount': int}
  # Return list of per-user dicts sorted by user_id
  res = {}
  for event in events:
    amount = event['amount']
    user_id = event['user_id']
    event_type = event['event_type']
    
    if user_id not in res:
      res[user_id] = {}
      
    if event_type not in res[user_id]:
      res[user_id][event_type] = 0

    res[user_id][event_type] += amount
  
  result = []
  for user_id in sorted(res):
    top3 = sorted(
      res[user_id].items(),
      key = lambda x: -x[1]
      )[:3]
    
    user_result = {"user_id":user_id}
    
    for event_type, total in top3:
      user_result[event_type] = total
    
    result.append(user_result)

  return result
