def apply_transforms(rows: list, transforms: dict) -> list:
  res = []
  
  for r in rows:
    new_row = r.copy() 
    
    for col, operation in transforms.items():
      if col not in new_row:
        continue
      value = new_row[col]
      if operation == 'upper':
        new_row[col] = value.upper() 
      elif operation == 'lower':
        new_row[col] = value.lower()
      elif operation == 'increment':
        new_row[col] = value + 1 
      elif operation == 'double':
        new_row[col] = value*2 
      
    res.append(new_row)

  return res
