import swisseph as swe
from datetime import datetime
from app.utils.time_utils import (
    julian_day_from_local,
    format_time,
    get_sunrise_sunset,
)
from app.constants import PLANET_SEQUENCE, DAY_RULERS, PLANET_INFO


# ---------- COLOR UTILS ----------

def lighten_hex_color(hex_color, factor=0.45):
    """
    Lighten a hex color by mixing it with white.
    factor: 0.0 = original, 1.0 = white
    """
    hex_color = hex_color.lstrip("#")

    r = int(hex_color[0:2], 16)
    g = int(hex_color[2:4], 16)
    b = int(hex_color[4:6], 16)

    r = int(r + (255 - r) * factor)
    g = int(g + (255 - g) * factor)
    b = int(b + (255 - b) * factor)

    return f"#{r:02X}{g:02X}{b:02X}"


# ---------- TIME UTILS ----------

def normalize_sort_time(start, sunrise):
    """
    Normalize time so the planetary day starts at sunrise.
    Keeps night hours after midnight in correct order.
    """
    return start + 24 if start < sunrise else start


def get_duration(start, end):
    """
    Duration in hours, safe across midnight.
    """
    duration = end - start
    if duration < 0:
        duration += 24
    return duration


def hour_contains_now(start, end, now_float):
    """
    Check if current time falls within a planetary hour,
    including midnight-crossing hours.
    """
    if start <= end:
        return start <= now_float < end
    return now_float >= start or now_float < end


# ---------- MAIN FUNCTION ----------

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
    # Birth data (kept for future astrology extensions)
    julian_day_from_local(
        birth_year,
        birth_month,
        birth_day,
        birth_hour,
        birth_minute,
        tz_offset
    )

    now = datetime.now()
    now_float = now.hour + now.minute / 60

    sunrise, sunset = get_sunrise_sunset(now, lat, lon)

    # Day / Night lengths
    day_length = sunset - sunrise
    night_length = 24 - day_length

    day_hour = day_length / 12
    night_hour = night_length / 12

    # Day ruler
    weekday = now.weekday()
    day_ruler = DAY_RULERS[weekday]
    start_index = PLANET_SEQUENCE.index(day_ruler)

    planetary_hours = []

    # ---------- DAY HOURS ----------
    for i in range(12):
        planet = PLANET_SEQUENCE[(start_index + i) % 7]
        start = sunrise + i * day_hour
        end = start + day_hour

        base_color = PLANET_INFO[planet]["color"]

        planetary_hours.append({
            "planet": planet,
            "icon": PLANET_INFO[planet]["icon"],
            "color1": lighten_hex_color(base_color),
            "color2": base_color,
            "start": start,
            "end": end,
            "duration": get_duration(start, end),
            "sort_index": normalize_sort_time(start, sunrise),
            "time": f"{format_time(start)}-{format_time(end)}",
            "is_day": True,
        })

    # ---------- NIGHT HOURS ----------
    for i in range(12):
        planet = PLANET_SEQUENCE[(start_index + 12 + i) % 7]
        start = sunset + i * night_hour
        if start >= 24:
            start -= 24

        end = start + night_hour
        if end >= 24:
            end -= 24

        base_color = PLANET_INFO[planet]["color"]

        planetary_hours.append({
            "planet": planet,
            "icon": PLANET_INFO[planet]["icon"],
            "color1": lighten_hex_color(base_color),
            "color2": base_color,
            "start": start,
            "end": end,
            "duration": get_duration(start, end),
            "sort_index": normalize_sort_time(start, sunrise),
            "time": f"{format_time(start)}-{format_time(end)}",
            "is_day": False,
        })

    # ---------- SORT ALL ----------
    planetary_hours.sort(key=lambda h: h["sort_index"])

    # ---------- FILTER CURRENT + UPCOMING ----------
    remaining_hours = []
    current_found = False

    for h in planetary_hours:
        if hour_contains_now(h["start"], h["end"], now_float):
            h["is_current"] = True
            remaining_hours.append(h)
            current_found = True
        elif current_found:
            h["is_current"] = False
            remaining_hours.append(h)

    # Safety fallback
    if not remaining_hours:
        planetary_hours[0]["is_current"] = True
        remaining_hours = planetary_hours

    # ---------- PERCENTAGE CALCULATION ----------
    total_duration = sum(h["duration"] for h in remaining_hours)

    for h in remaining_hours:
        h["percentage"] = h["duration"] / total_duration

    # ---------- FINAL RESPONSE ----------
    return {
        "title": "Planetary Hours",
        "meta": {
            "date": now.strftime("%Y-%m-%d"),
            "day_ruler": day_ruler,
            "sunrise": format_time(sunrise),
            "sunset": format_time(sunset),
            "location": {
                "lat": lat,
                "lon": lon
            }
        },
        "hours": [
            {
                "planet": h["planet"],
                "icon": h["icon"],
                "time": h["time"],
                "is_day": h["is_day"],
                "is_current": h["is_current"],
                "percentage": h["percentage"],
                "color1": h["color1"],
                "color2": h["color2"],
            }
            for h in remaining_hours
        ]
    }
