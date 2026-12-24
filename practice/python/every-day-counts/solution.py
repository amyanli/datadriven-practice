def row_sums(matrix):
  res = []
  
  for row in matrix:
    res.append(sum(row))

  return res
