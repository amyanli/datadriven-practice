select category, avg(rating) as avg_rating 
from products 
group by 1 
order by 2 desc
