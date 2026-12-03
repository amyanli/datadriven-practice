def portfolio_profit_calculator(prices: dict[str, float], purchases: list[list]):
  latest_date = max(prices)
  latest_price = prices[latest_date]
  
  total_gain = 0
  
  for purchasedate, quantity in purchases:
    purchaseprice = prices[purchasedate]
    gain = quantity*(latest_price - purchaseprice)
    total_gain += gain
   
  return total_gain
