def group_by_first_char(strings: list) -> dict:
  res = {} 
  for s in strings:
    if s[0].lower() in res:
      res[s[0].lower()].append(s)
    else:
      res[s[0].lower()] = [s]






  return res
