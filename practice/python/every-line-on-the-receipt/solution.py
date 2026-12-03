def flatten_transactions(events: list[dict]) -> list[dict]:
  res = []
  for event in events:
    for item in event['items']:
      res.append({
        'store_id': event['store_id'],
        'item_name': item['item_name'],
        'timestamp': event['timestamp'],
        'item_price': item['item_price']
        })

  return res
