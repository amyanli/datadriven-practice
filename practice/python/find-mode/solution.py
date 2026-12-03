import collections 
def most_frequent(lst):
  counts = collections.Counter(lst)
  counts = sorted(counts.items(),key = lambda x: -x[1])
  return counts[0][0]
