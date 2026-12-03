def filter_odd_digits(s: str) -> str:
  res = []
  
  for d in s:
    if int(d)%2 == 1:
      res.append(d)
      
  return ''.join(res) if len(res) > 0 else ""
