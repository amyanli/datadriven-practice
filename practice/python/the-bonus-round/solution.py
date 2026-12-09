def dice_score(rolls: list[int]) -> int:
  if not rolls:
    return 0
  res = rolls[0]
  for i in range(1,len(rolls)):
    if rolls[i] == rolls[i-1]:
      res = res + 2*rolls[i] + rolls[i]
    else:
      res += rolls[i]
      
  return res
