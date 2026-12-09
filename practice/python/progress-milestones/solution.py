def progress_milestones(k: int):
  res = []
  for i in range(1, 11):
    res.append(int(i*k*0.1))
  return res
  
