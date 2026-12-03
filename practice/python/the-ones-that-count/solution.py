def activity_time_ledger(activities: list[dict], targets: list[str]) -> int:
  res = 0
  for activity in activities:
    name = activity["name"]
    minutes = activity["minutes"]
    if name in targets:
      res += minutes
  
  return res
  
