def find_missing_ranges(nums: list, lower: int, upper: int) -> list:
  left = lower

  res = []
  for num in nums:
    if num > left:
      res.append([left, num-1])
    left = num + 1
  
  if left <= upper:
    res.append([left, upper])
  
  return res
