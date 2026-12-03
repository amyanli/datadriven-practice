def hourly_event_counts(logs: list[tuple[str, str]]) -> dict[str, dict[str, int]]:
  res = {}
  for log in logs:
    date = log[0][0:13]
    if date in res:
      if log[1] not in res[date]:
        res[date][log[1]] = 1
      else:
        res[date][log[1]] += 1
    else:
      res[date] = {}
      res[date][log[1]] = 1
  return res
  
