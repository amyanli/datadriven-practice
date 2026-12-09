def product_except_self_no_div(nums: list) -> list:
  n = len(nums)
  res = [1]*n
  prefix = 1 
  
  for i in range(n):
    res[i] = prefix
    prefix *= nums[i]
    
  suffix = 1
  
  for j in range(n-1, -1, -1):
    res[j] *= suffix 
    suffix *= nums[j]

  return res
 
