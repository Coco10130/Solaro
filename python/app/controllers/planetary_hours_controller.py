"""
Planetary Hours Controller

FILE: app/controllers/planetary_hours_controller.py
ACTION: Replace your existing file with this one
"""
from datetime import datetime, timedelta, timezone

from app.utils.time_utils import get_sunrise_sunset, format_time
from app.utils.planetary_hours_utils import (
    lighten_hex_color,
    normalize_hour,
    is_time_in_range,
    get_progress_in_hour,
    calculate_time_details,
)
from app.constants import PLANET_SEQUENCE, DAY_RULERS, PLANET_INFO


def _build_all_hours(sunrise, sunset, day_start_index):
    """
    Build all 24 planetary hours for the day.
    
    Args:
        sunrise: Sunrise time as decimal hour
        sunset: Sunset time as decimal hour
        day_start_index: Index of day ruler in PLANET_SEQUENCE
    
    Returns:
        List of 24 planetary hour dicts
    """
    day_length = sunset - sunrise
    night_length = 24 - day_length
    day_hour_duration = day_length / 12
    night_hour_duration = night_length / 12
    
    all_hours = []
    
    # Day hours (12 hours from sunrise)
    for i in range(12):
        planet_index = (day_start_index + i) % 7
        planet = PLANET_SEQUENCE[planet_index]
        start = sunrise + i * day_hour_duration
        
        all_hours.append({
            "planet": planet,
            "start": start,
            "end": start + day_hour_duration,
            "duration": day_hour_duration,
            "is_day": True,
        })
    
    # Night hours (12 hours from sunset)
    for i in range(12):
        planet_index = (day_start_index + 12 + i) % 7
        planet = PLANET_SEQUENCE[planet_index]
        start = normalize_hour(sunset + i * night_hour_duration)
        
        all_hours.append({
            "planet": planet,
            "start": start,
            "end": normalize_hour(start + night_hour_duration),
            "duration": night_hour_duration,
            "is_day": False,
        })
    
    return all_hours


def _find_current_hour_index(all_hours, now_float):
    """
    Find the index of the current planetary hour.
    
    Args:
        all_hours: List of all 24 planetary hours
        now_float: Current time as decimal hour
    
    Returns:
        Index of current hour in all_hours list
    """
    for i, h in enumerate(all_hours):
        if is_time_in_range(now_float, h["start"], h["end"]):
            return i
    return 0


def _build_hour_response(hour_data, progress, is_current):
    """
    Build response dict for a single planetary hour.
    
    Args:
        hour_data: Raw hour data dict
        progress: Progress value (0.0-1.0) or 0.0 if not current
        is_current: Whether this is the current hour
    
    Returns:
        Formatted hour response dict
    """
    planet = hour_data["planet"]
    base_color = PLANET_INFO[planet]["color"]
    
    if is_current:
        time_details = calculate_time_details(progress, hour_data["duration"])
    else:
        time_details = {
            "elapsed_minutes": 0,
            "elapsed_seconds": 0,
            "remaining_minutes": int(hour_data["duration"] * 60),
            "remaining_seconds": int(hour_data["duration"] * 3600),
        }
    
    return {
        "planet": planet,
        "icon": PLANET_INFO[planet]["icon"],
        "time": f"{format_time(hour_data['start'])} - {format_time(hour_data['end'])}",
        "is_day": hour_data["is_day"],
        "is_current": is_current,
        "percentage": round(progress, 4),
        "progress_percent": round(progress * 100, 1),
        "elapsed_minutes": time_details["elapsed_minutes"],
        "remaining_minutes": time_details["remaining_minutes"],
        "color1": lighten_hex_color(base_color),
        "color2": base_color,
    }


def get_planetary_hours(lat, lon, tz_offset=0):
    """
    Get the current planetary hour cycle (7 planets starting from current).
    
    Args:
        lat: Latitude
        lon: Longitude  
        tz_offset: Timezone offset in hours (default: 0)
    
    Returns:
        Dict with current hour info and next 7 planetary hours
        with dynamic progress percentage.
    """
    # Current time
    tz = timezone(timedelta(hours=tz_offset))
    now = datetime.now(tz)
    now_float = now.hour + now.minute / 60 + now.second / 3600
    
    # Get sunrise/sunset
    sunrise, sunset = get_sunrise_sunset(now, lat, lon)
    
    # Get day ruler
    weekday = now.weekday()
    day_ruler = DAY_RULERS[weekday]
    day_start_index = PLANET_SEQUENCE.index(day_ruler)
    
    # Build all 24 hours
    all_hours = _build_all_hours(sunrise, sunset, day_start_index)
    
    # Find current hour
    current_index = _find_current_hour_index(all_hours, now_float)
    current_hour = all_hours[current_index]
    
    # Calculate current progress
    current_progress = get_progress_in_hour(
        now_float,
        current_hour["start"],
        current_hour["duration"]
    )
    
    # Build 7 consecutive hours
    result_hours = []
    for i in range(7):
        idx = (current_index + i) % 24
        hour_data = all_hours[idx]
        is_current = (i == 0)
        progress = current_progress if is_current else 0.0
        
        result_hours.append(_build_hour_response(hour_data, progress, is_current))
    
    # Current hour summary
    current_planet = current_hour["planet"]
    time_details = calculate_time_details(current_progress, current_hour["duration"])
    
    return {
        "title": "Planetary Hours",
        "meta": {
            "date": now.strftime("%Y-%m-%d"),
            "time": now.strftime("%H:%M:%S"),
            "day_ruler": day_ruler,
            "sunrise": format_time(sunrise),
            "sunset": format_time(sunset),
            "location": {"lat": lat, "lon": lon},
        },
        "current": {
            "planet": current_planet,
            "icon": PLANET_INFO[current_planet]["icon"],
            "is_day": current_hour["is_day"],
            "progress": round(current_progress, 4),
            "progress_percent": round(current_progress * 100, 1),
            **time_details,
        },
        "hours": result_hours,
    }