def filter_records(records, criteria):
  if not records:
    return []
  
  res = []
  
  for record in records:
    if all(record.get(key) == value for key, value in criteria.items()):
      res.append(record)
      
  return res
