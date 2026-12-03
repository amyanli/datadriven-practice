def count_log_levels(log_lines: list[str]) -> list:
  counts = {}

  for log in log_lines:
    level = 'UNKNOWN'
    
    if log.startswith('[') and ']' in log:
      end = log.index(']')
      head = log[1:end].strip()
      
      # if head and (end == len(log) - 1 or log[end + 1] == ' '):
      if head:
        level = head
    
    counts[level] = counts.get(level, 0) + 1
  
  return [counts, max(counts, key=counts.get) if counts else '']
