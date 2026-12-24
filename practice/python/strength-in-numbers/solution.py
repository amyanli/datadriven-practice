import collections 
def the_crowd_splitter(nums: list[int]):
  nums = sorted(nums)
  
  return nums[len(nums)//2]
