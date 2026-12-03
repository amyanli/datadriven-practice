def chunk_list(records, n):
  start = 0
  res = []
  while start  < len(records):
    cur = []
    end = min(start +n, len(records))
    while start < end:
      cur.append(records[start])
      start += 1
    res.append(cur)
  
  
  return res
