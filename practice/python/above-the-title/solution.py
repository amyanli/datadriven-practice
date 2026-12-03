import collections
def actor_genre_box_office(movies: list[dict], actors: list[dict], mapping: list[dict], genre: str, min_rating: float) -> dict:
  res = collections.defaultdict(int)
  
  qualified_movies = {}
  
  for movie in movies:
    if movie['genre'] == genre and movie['rating'] >= min_rating:
      qualified_movies[movie['movie_id']] = movie['box_office']
   
  actor_dict = {}
  for actor in actors:
    actor_dict[actor['actor_id']] = actor['name']
   
  for row in mapping:
    actor_id = row['actor_id']
    movie_id = row['movie_id']
    
    if movie_id not in qualified_movies:
      continue
    if actor_id not in actor_dict:
      continue
    name = actor_dict[actor_id]
    res[name] += qualified_movies[movie_id]
  return res
  
