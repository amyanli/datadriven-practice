def column_shuffle(records):
  groups = {}
  for row in records:
    ids = row['id']
    amounts = row['amount']
    
    if ids not in groups:
      groups[ids] = []
    
    groups[ids].append(amounts)
    
  res = []
  
  for ids, amounts in groups.items():
    row = {"id":ids}
    for i, amount in enumerate(amounts, start = 1):
      row[f"amount_{i}"] = amount
    res.append(row)
  
  return res
