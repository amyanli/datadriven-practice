import collections 
def group_events(events):
  res = collections.defaultdict(list)
  for e in events:
    res[e[0]].append(e)
  return dict(res)
