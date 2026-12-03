def nth_highest_key(n: int, data: dict[str, int]) -> str:
  if n > len(data):
    return None
  
  players = sorted(
    data.items(),
    key = lambda x: (-x[1], x[0])
    )

  return players[n-1][0]
