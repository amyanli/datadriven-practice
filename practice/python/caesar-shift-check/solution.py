def caesar_shift_check(a: str, b: str):
  if not a or not b:
    return True 
  k = (ord(b[0]) - ord(a[0])) %26
  
  for i in range(len(a)):
    shift = (ord(b[i]) - ord(a[i]))%26
    
    if shift != k:
      return False
  
  return True
  
  
  
