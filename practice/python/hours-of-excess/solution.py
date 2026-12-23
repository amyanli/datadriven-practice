def detect_outliers(values: list, k: float) -> list:
  
  mean = sum(values)*k/len(values)
  res = []
  
  for i in range(len(values)):
    if values[i] > mean:
      res.append(i)

  return res
