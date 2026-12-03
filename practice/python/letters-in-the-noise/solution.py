import collections 
def character_occurrence_map(s: str):
  count = collections.Counter()
  
  for char in s.lower():
    if char.isalpha():
      count[char] += 1
  
  res = sorted(count.items())
  
  return [[char, freq] for char, freq in res]
