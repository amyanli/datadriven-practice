import collections
def count_good_pairs(nums: list) -> int:
  counts = collections.Counter(nums)
  
  res = 0
  
  for c in counts.values():
    res += c*(c-1)//2

  return res
