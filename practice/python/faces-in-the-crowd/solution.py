def new_faces(daily_visitors):
  vistorlist = []
  res = []
  for i in range(len(daily_visitors)):
    names = daily_visitors[i]
    cur = 0
    for name in set(names):
      if name not in vistorlist:
        cur += 1
        vistorlist.append(name)
    res.append(cur)
    
  return res
