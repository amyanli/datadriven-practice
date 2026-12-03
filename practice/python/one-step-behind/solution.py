def lag(values: list) -> list:
  res = [None]
  if not values:
    return []
  if len(values) == 1:
    return res
   
  
  return res + values[:len(values)-1]
