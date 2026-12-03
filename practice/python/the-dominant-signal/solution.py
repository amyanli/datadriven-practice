import collections
def most_frequent(items: list) -> list:
  counts = collections.Counter(items)
  if not counts:
    return []
  res = []
  target = max(counts.values())
  
  for c, value in counts.items():
    if value == target:
      res.append(c)
  return sorted(res)
