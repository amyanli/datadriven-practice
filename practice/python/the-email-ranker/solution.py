def rank_by_email_activity(activities: list[dict]) -> list[dict]:
  users_dict = {}
  
  for row in activities:
    user_id = row['user_id']
    if user_id not in users_dict:
      users_dict[user_id] = 1
    else:
      users_dict[user_id] += 1
  
  users_dict = sorted(users_dict.items(), key = lambda x: (-x[1], x[0]))
  rank = 0
  res = []
  prev_count = None
  prev_rank = 0
  for i, (user_id, counts) in enumerate(users_dict):
    if counts != prev_count:
      rank = prev_rank + 1
    res.append(
      {"rank": rank,
        "user_id": user_id,
        "activity_count": counts
      }
      )
    prev_count = counts
    prev_rank = rank
    
    
  return res
