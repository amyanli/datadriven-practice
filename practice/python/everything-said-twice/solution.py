import collections
def word_counts(text: str) -> dict:
  res = collections.defaultdict(int)
  for w in text.split():
    res[w] += 1
  
  return res
