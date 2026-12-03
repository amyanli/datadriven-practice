def rotate_list(consumers, shift):
  if not consumers:
    return consumers 
  n = len(consumers)
  shift = shift%n
  return consumers[-shift:] + consumers[:-shift]
 
