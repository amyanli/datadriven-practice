import math
def detect_anomalies(data: list[tuple[float, float]], window: int, threshold: float) -> list[dict]:
  result = []

  for i in range(window, len(data)):

    # Step 1: Get the previous window readings
    previous = [
      data[j][1]
      for j in range(i - window, i)
    ]

    # Step 2: Calculate the average
    mean = sum(previous) / window

    # Step 3: Calculate population standard deviation
    variance = sum(
      (x - mean) ** 2 for x in previous
    ) / window

    std = math.sqrt(variance)

    # Step 4: Skip a perfectly flat window
    if std == 0:
      continue

    # Step 5: Calculate the current reading's z-score
    timestamp, value = data[i]
    z_score = (value - mean) / std

    # Step 6: Flag if beyond the threshold
    if abs(z_score) > threshold:
      result.append({
        "timestamp": timestamp,
        "value": value,
        "rolling_mean": round(mean, 2),
        "rolling_std": round(std, 2),
        "z_score": round(z_score, 2)
      })

  return result
