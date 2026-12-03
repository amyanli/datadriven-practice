def earliest_partners(amounts, target):
  res = []
  seen = {}
  
  for i, num in enumerate(amounts):
    if target - num in seen:
      res.append(seen[target-num])
    else:
      res.append(-1)
    
    if num not in seen:
      seen[num] = i
    
  return res
