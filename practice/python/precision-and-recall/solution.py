def precision_and_recall(actual: list[int], predicted: list[int]):
  tp, tn, fp, fn = 0, 0, 0, 0
  
  for a, p in zip(actual, predicted):
    if a == 1 and p == 1:
      tp += 1
    elif a == 1 and p == 0:
      fn += 1
    elif a == 0 and p == 1:
      fp += 1
    else:
      tn += 1
        
    
  if tp+fp == 0:
    precision = 0.0
  else:
    precision = tp/(tp+fp)
    
  if tp+fn == 0:
    recall = 0.0
  else:
    recall= tp/(tp+fn)
    
  return {"precision": precision, "recall": recall}
       
    
  
