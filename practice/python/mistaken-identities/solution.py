def group_by_char_set(words: list[str]) -> list[list[str]]:
  res = {}
  
  for w in words:
    key = tuple(sorted(set(w)))
    if key in res:
      res[key].append(w)
    else:
      res[key] = [w]
      
  return list(res.values())
