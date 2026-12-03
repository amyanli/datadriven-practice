import collections
def majority_element(nums: list[int]) -> int:
  target = len(nums)//2
  
  counts = collections.Counter(nums)
  
  for key, value in counts.items():
    if value > target:
      return key 
