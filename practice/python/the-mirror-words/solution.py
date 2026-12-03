def reverse_each_word(sentence):
  res = []
  for s in list(sentence.split(" ")):
    res.append(''.join(list(s)[::-1]))
  return ' '.join(res)
