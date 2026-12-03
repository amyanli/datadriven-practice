import collections
def partition_by(records, key):
  res = collections.defaultdict(list)
  for r in records:
      res[r[key]].append(r)
  return dict(res)
