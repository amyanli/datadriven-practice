def moving_average(nums, k):
  if not nums or k > len(nums):
    return []
  
  res = []
  
  for i in range(len(nums)-k+1):
    res.append(round(sum(nums[i:i+k])/k,2))






  return res
