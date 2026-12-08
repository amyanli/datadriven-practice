select category, min(price) as floor_price,
max(price) as ceiling_price,
max(price) - min(price) as price_spread
  from products 
  where rating is not null
  and in_stock = 0
group by 1
