def fibonacci_iterative(n: int) -> list[int]:
  if n == 0:
    return []
  if n == 1:
    return [0]
  
  res = [0, 1]
  
  for i in range(2,n):
    res.append(res[i-1]+res[i-2])

  return res
