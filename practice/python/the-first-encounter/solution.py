import collections
def string_to_number_mapping(s: str) -> dict:
  res = collections.defaultdict(int)
  sl = list(s)
  for i in range(len(sl)):
    if sl[i] not in res:
      res[sl[i]] = i
  return res
