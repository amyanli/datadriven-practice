def borrow_positions(a, b):
  result = []
  borrow = 0 
  
  for i in range(len(a)):
    x = a[i]
    y = b[i] if i < len(b) else 0 
    
    diff = x - y - borrow 
    if diff < 0:
      result.append(i)
      borrow = 1
    else:
      borrow = 0
  
  return result
