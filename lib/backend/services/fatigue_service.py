def calculate_fatigue(steps, sleep_hours, heart_rate):

    fatigue_raw = (steps * 0.0005) + (8 - sleep_hours) + (heart_rate * 0.01)

    fatigue_score = fatigue_raw * 20

    fatigue_score = max(0, min(fatigue_score, 100))

    return round(fatigue_score, 2)