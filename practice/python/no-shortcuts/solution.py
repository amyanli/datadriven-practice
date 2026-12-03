def peak_reading(readings: list[int]):
  if not readings:
    return None
  res = float('-inf')
  for n in readings:
    if res < n:
      res = n 
  
  return res
