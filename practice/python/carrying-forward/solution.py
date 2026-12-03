def running_total(deposits):
  if not deposits:
    return []
  
  cur = deposits[0]
  res = [cur]
  
  for i in range(1, len(deposits)):
    cur += deposits[i]
    res.append(cur)


  return res
