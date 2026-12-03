def the_character_map(records):
  res = {}
  for key, value in records:
    res[key] = res.get(key,0) + value
  return res
