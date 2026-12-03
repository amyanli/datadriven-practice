def flatten(nested):
  res = []
  
  for item in nested:
    if isinstance(item,list):
      res.extend(item)
    else:
      res.append(item)

  return res
 
