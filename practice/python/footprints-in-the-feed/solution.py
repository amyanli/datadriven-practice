def aggregate_trades(lines: list[str]) -> list:
  daily_total = {}
  daily_exchange = {}
  
  for line in lines:
    date,process,host,log_message,byte_count = line.split(",")
    
    byte_count = int(byte_count)
    
    exchange = process.split("_")[0]

    daily_total[date] = daily_total.get(date,0) + byte_count
    if date not in daily_exchange:
      daily_exchange[date] = {}
      
    daily_exchange[date][exchange] = daily_exchange[date].get(exchange,0)+ byte_count 

  return [daily_total, daily_exchange]
