def classify_moon_phase(angle):
    if angle < 45:
        return "New Moon"
    elif angle < 90:
        return "Waxing Crescent"
    elif angle < 135:
        return "First Quarter"
    elif angle < 180:
        return "Waxing Gibbous"
    elif angle < 225:
        return "Full Moon"
    elif angle < 270:
        return "Waning Gibbous"
    elif angle < 315:
        return "Last Quarter"
    return "Waning Crescent"
