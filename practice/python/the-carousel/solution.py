def rotate_left(lst, k):
  if not lst or k == 0:
    return lst
  offset = k%len(lst)
  # print(offset)
  return lst[offset:]+lst[:offset]
