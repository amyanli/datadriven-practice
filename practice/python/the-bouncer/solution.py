def door_checks(ops: list[list]) -> list:
  namedict = {}
  res = []
  for row in ops:
    action = row[0]
    name = row[1].lower()
    if action == 'grant':
      namedict[name] = True
    elif action == 'revoke':
      namedict[name] = False
    elif action == 'check':
      res.append(namedict.get(name,False))

  return res
