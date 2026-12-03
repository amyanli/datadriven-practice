import collections
def run_length_encode(s: str) -> str:
  res = []
  if not s:
    return ''
  cur = s[0]
  n = 1
  for i in range(1,len(s)):
    if s[i] == cur:
      n += 1
    else:
      res.append(cur+str(n))
      cur = s[i]
      n = 1
  res.append(cur+str(n))
  
  
  return ''.join(res)
  
