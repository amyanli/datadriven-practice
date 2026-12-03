def group_averages(data):
 total = {}
 counts = {}
 res = {}
  
 for name, value in data:
   total[name] = total.get(name,0) + value
   counts[name] = counts.get(name,0) + 1
  
 for name in total:
   res[name] = total[name] / counts[name]
   
 return res
