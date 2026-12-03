def merge_overlapping_time_ranges(intervals: list[list[int]]):
  
  if not intervals:
    return []
  
  intervals = sorted(intervals, key = lambda x: x[0])
  
  res = [intervals[0].copy()]
  
  for start, end in intervals[1:]:
    if start <= res[-1][1]:
      res[-1][1] = max(end, res[-1][1])
    else:
      res.append([start,end])
  
  
  return res
      
  
