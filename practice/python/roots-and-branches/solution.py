def build_file_tree(paths: list[str]) -> dict:
  res = {} 
  
  for path in paths:
    parts = path.split("/")
    
    current = res 
    
    for i in range(len(parts)):
      part = parts[i]
      if i == len(parts) - 1:
        current[part] = None
      else:
        if part not in current:
          current[part] = {}
        current = current[part]
  
  return res
