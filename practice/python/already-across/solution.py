def transfer_files(event_keys, source, dest):
  event_keys_values = {}
  
  for event in event_keys:
    if event in source:
      event_keys_values[event]=source[event]
    
  res = []
  
  for event in event_keys_values:
    if event not in dest or dest[event] != event_keys_values[event]:
      res.append(event)
    
  return res
