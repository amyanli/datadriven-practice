def extract_diagonal(cells: list, size: int) -> list:
  
  res = []
  start = 0 
  cur = 0
  while start < len(cells):
    
    res.append(cells[cur])
    cur = cur + size + 1
    start = start + size 
  
  return res
