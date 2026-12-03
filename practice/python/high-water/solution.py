def high_water_marks(readings):
  res = []
  cur = float('-inf')
  
  for num in readings:
    if num > cur:
      cur = num
    res.append(cur)

  return res
