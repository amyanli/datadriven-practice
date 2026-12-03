import hashlib 
def url_shortener_encode(url: str, code_map: dict) -> str:
  digest = hashlib.md5(url.encode()).hexdigest()
  length = 6
  while digest[:length] in code_map and code_map[digest[:length]] != url:
    length += 1
  
  code = digest[:length]
  code_map[code] = url
  
  return code
