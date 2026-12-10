def find_marker_windows(sequence, marker):
  n = len(marker)
  res = []
  for i in range(len(sequence) - n+1):
    if sorted(sequence[i:n+i])== sorted(marker):
      res.append(i)
  return res
