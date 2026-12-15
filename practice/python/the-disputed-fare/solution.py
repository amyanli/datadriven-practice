def find_fare_pair(fares, target):
  
  aggdict = {}

  for i, value in enumerate(fares):
    if target - value in aggdict:
      return [aggdict[target-value], i]
    
    if value not in aggdict:
      aggdict[value] = i
  
  return None 
