def sequential_word_pairs(text: str):
  if not text:
    return []
  res = []
  texts = text.split()
  cur = [texts[0]]
  
  for i in range(1,len(texts)):
     cur.append(texts[i])
     res.append(cur)
     cur = [cur[-1]]
  
  
  
  return  res
  
