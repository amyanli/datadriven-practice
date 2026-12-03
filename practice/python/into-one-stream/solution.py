def flatten_the_nest(items: list):
  res = []
  def dfs(arr):
    for item in arr:
      if isinstance(item,list):
        dfs(item)
      else:
        res.append(item)
  dfs(items)
  
  return res
