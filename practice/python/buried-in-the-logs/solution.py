import collections, json 
def count_json_numbers(json_strings: list[str]) -> dict:
  counts= collections.defaultdict(int)
  
  def dfs(obj):
    if type(obj) is int:
      counts[str(obj)]+= 1
    elif isinstance(obj, dict):
      for value in obj.values():
        dfs(value)
    elif isinstance(obj, list):
      for l in obj:
        dfs(l)
  
  for j in json_strings:
    data = json.loads(j)
    dfs(data)
  
  return dict(counts)
