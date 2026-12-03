def rename_keys(record: dict, mapping: dict) -> dict:
  res = {}
  
  for r, v in record.items():
    if r in mapping.keys():
      res[mapping[r]] = v 
    else:
      res[r] = v








  return res
