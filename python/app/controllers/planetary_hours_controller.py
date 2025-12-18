import swisseph as swe
from datetime import datetime
from app.models.astrology_model import get_sign
from app.utils.time_utils import julian_day_from_local, format_time, get_sunrise_sunset
from app.constants import PLANET_SEQUENCE, DAY_RULERS, PLANET_INFO


def get_planetary_hours(
    birth_year,
    birth_month,
    birth_day,
    birth_hour,
    birth_minute,
    tz_offset,
    lat,
    lon
):
    # Birth data (only for metadata)
    birth_jd, _, _ = julian_day_from_local(
        birth_year, birth_month, birth_day,
        birth_hour, birth_minute, tz_offset
    )

    # Today
    now = datetime.now()
    today_jd = swe.julday(now.year, now.month, now.day, 12.0)

    sunrise, sunset = get_sunrise_sunset(now, lat, lon)

    # Day / night lengths (in hours)
    day_length = sunset - sunrise
    night_length = 24 - day_length

    day_hour = day_length / 12
    night_hour = night_length / 12

    # Day ruler
    weekday = now.weekday()
    day_ruler = DAY_RULERS[weekday]
    start_index = PLANET_SEQUENCE.index(day_ruler)

    planetary_hours = []

    # -------- DAY HOURS --------
    for i in range(12):
        planet = PLANET_SEQUENCE[(start_index + i) % 7]
        start = sunrise + i * day_hour
        end = start + day_hour

        planetary_hours.append({
            "planet": planet,
            "icon": PLANET_INFO[planet]["icon"],
            "color": PLANET_INFO[planet]["color"],
            "start": start,
            "end": end,
            "time": f"{format_time(start)}-{format_time(end)}",
            "is_day": True
        })

    # -------- NIGHT HOURS --------
    for i in range(12):
        planet = PLANET_SEQUENCE[(start_index + 12 + i) % 7]
        start = sunset + i * night_hour
        if start >= 24:
            start -= 24
        end = start + night_hour

        planetary_hours.append({
            "planet": planet,
            "icon": PLANET_INFO[planet]["icon"],
            "color": PLANET_INFO[planet]["color"],
            "start": start,
            "end": end,
            "time": f"{format_time(start)}-{format_time(end)}",
            "is_day": False
        })

    # -------- CURRENT HOUR --------
    now_float = now.hour + now.minute / 60

    current = None
    current_index = 0

    for i, h in enumerate(planetary_hours):
        if h["start"] <= now_float < h["end"]:
            current = h
            current_index = i
            break

    if current is None:
        current = planetary_hours[0]

    # -------- UPCOMING (ALL REMAINING) --------
    upcoming = planetary_hours[current_index + 1:]

    return {
        "title": "Planetary Hours",
        "meta": {
            "date": now.strftime("%Y-%m-%d"),
            "day_ruler": day_ruler,
            "sunrise": format_time(sunrise),
            "sunset": format_time(sunset),
            "location": {"lat": lat, "lon": lon}
        },
        "current": {
            "planet": current["planet"],
            "icon": current["icon"],
            "color": current["color"],
            "time": current["time"],
            "is_day": current["is_day"]
        },
        "upcoming": [
            {
                "planet": h["planet"],
                "icon": h["icon"],
                "color": h["color"],
                "time": h["time"],
                "is_day": h["is_day"]
            }
            for h in upcoming
        ]
    }
