def daily_temperatures(temps: list) -> list:
  
  res = [0]*len(temps)
  
  stack = []

  for i, temp in enumerate(temps):
    while stack and temp > temps[stack[-1]]:
      prev_i = stack.pop()
      res[prev_i] = i - prev_i
    stack.append(i)
    
  return res
