def triangle_validator(lengths: list[int]):
  lengths.sort()
  res = 0
  
  for right in range(len(lengths)-1, 1, -1):
    left = 0
    mid = right -1 
    
    while left < mid:
      if lengths[left] + lengths[mid] > lengths[right]:
        res += mid - left 
        mid -= 1
      else:
        left += 1
        
  return res 
  
