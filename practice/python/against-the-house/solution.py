import collections 
def dice_roll_scoring(dice: list[int]):
  counts = collections.Counter(dice)
  freq = list(counts.values())
  if 5 in freq:
    return 50
  if 4 in freq:
    return 40
  if sorted(freq) == [2,3]:
    return 25

  return sum(dice)
