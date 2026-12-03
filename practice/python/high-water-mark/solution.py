def high_water_marks(readings: list) -> list:
  res = []
  cur = float('-inf')
  
  for r in readings:
    if r > cur:
      cur = r
    res.append(cur)

  return res
