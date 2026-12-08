def single_element_among_pairs(nums: list[int]):
  res = []
  
  for num in nums:
    if num not in res:
      res.append(num)
    else:
      res.remove(num)
  
  return res[0]
  
