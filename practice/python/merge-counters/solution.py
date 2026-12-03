def merge_dicts(d1, d2):
  res = {}
  for item in d1:
    res[item] = res.get(item,0) + d1[item]
  for item in d2:
    res[item] = res.get(item,0) + d2[item]
  return res
