import swisseph as swe
from datetime import datetime, timezone

# 8 Lunar Phases (no icons)
LUNAR_PHASES = [
    {"name": "New Moon", "angle": 0},
    {"name": "Waxing Crescent", "angle": 45},
    {"name": "First Quarter", "angle": 90},
    {"name": "Waxing Gibbous", "angle": 135},
    {"name": "Full Moon", "angle": 180},
    {"name": "Waning Gibbous", "angle": 225},
    {"name": "Last Quarter", "angle": 270},
    {"name": "Waning Crescent", "angle": 315},
]

# Major events to track
MAJOR_EVENTS = ["New Moon", "First Quarter", "Full Moon", "Last Quarter"]

# Astrological Lunar Day Meanings (1-30)
LUNAR_DAY_MEANINGS = {
    1: {"quality": "excellent", "description": "New beginnings, set intentions"},
    2: {"quality": "good", "description": "Gather resources, start journeys"},
    3: {"quality": "good", "description": "Active work, take action"},
    4: {"quality": "neutral", "description": "Stay calm, avoid conflicts"},
    5: {"quality": "good", "description": "Loyalty and faithfulness rewarded"},
    6: {"quality": "excellent", "description": "Intuition heightened, renewal"},
    7: {"quality": "excellent", "description": "Perfect for decision making"},
    8: {"quality": "good", "description": "Transformation and change"},
    9: {"quality": "difficult", "description": "Caution advised, inner work"},
    10: {"quality": "excellent", "description": "Family, roots, and traditions"},
    11: {"quality": "powerful", "description": "Peak energy, bold actions"},
    12: {"quality": "good", "description": "Love, compassion, harmony"},
    13: {"quality": "neutral", "description": "Learning and gathering wisdom"},
    14: {"quality": "excellent", "description": "Clarity of purpose, calling"},
    15: {"quality": "powerful", "description": "Full Moon energy, culmination"},
    16: {"quality": "good", "description": "Balance and moderation"},
    17: {"quality": "good", "description": "Joy, celebration, freedom"},
    18: {"quality": "difficult", "description": "Ego challenges, stay humble"},
    19: {"quality": "difficult", "description": "Purification, avoid new starts"},
    20: {"quality": "excellent", "description": "Spiritual growth, elevation"},
    21: {"quality": "good", "description": "Courage and heroic actions"},
    22: {"quality": "good", "description": "Wisdom, learning, teaching"},
    23: {"quality": "difficult", "description": "Protect your energy"},
    24: {"quality": "good", "description": "Creative force awakens"},
    25: {"quality": "neutral", "description": "Dreams and visions active"},
    26: {"quality": "difficult", "description": "Rest, avoid major decisions"},
    27: {"quality": "good", "description": "Mysteries revealed, insights"},
    28: {"quality": "good", "description": "Harmony, peaceful activities"},
    29: {"quality": "difficult", "description": "Release and let go"},
    30: {"quality": "neutral", "description": "Completion, forgiveness"},
}

# Zodiac Signs
ZODIAC_SIGNS = [
    "Aries", "Taurus", "Gemini", "Cancer",
    "Leo", "Virgo", "Libra", "Scorpio",
    "Sagittarius", "Capricorn", "Aquarius", "Pisces"
]


def julian_day_from_datetime(dt: datetime) -> float:
    """Convert datetime to Julian Day."""
    return swe.julday(
        dt.year, dt.month, dt.day,
        dt.hour + dt.minute / 60 + dt.second / 3600,
        swe.GREG_CAL,
    )


def jd_to_datetime(jd: float) -> datetime:
    """Convert Julian Day to UTC datetime."""
    year, month, day, hour = swe.revjul(jd, swe.GREG_CAL)
    return datetime(
        year, month, day,
        int(hour),
        int((hour % 1) * 60),
        int(((hour % 1) * 60 % 1) * 60),
        tzinfo=timezone.utc,
    )


def get_moon_sun_angle(jd: float) -> float:
    """Get Moon-Sun elongation angle (0-360)."""
    moon_pos, _ = swe.calc_ut(jd, swe.MOON)
    sun_pos, _ = swe.calc_ut(jd, swe.SUN)
    return (moon_pos[0] - sun_pos[0]) % 360


def get_moon_sign(jd: float) -> str:
    """Get the zodiac sign the Moon is in."""
    moon_pos, _ = swe.calc_ut(jd, swe.MOON)
    sign_index = int(moon_pos[0] // 30)
    return ZODIAC_SIGNS[sign_index]


def get_moon_degree(jd: float) -> dict:
    """Get Moon position with sign and degree."""
    moon_pos, _ = swe.calc_ut(jd, swe.MOON)
    longitude = moon_pos[0]
    sign_index = int(longitude // 30)
    degree_in_sign = longitude % 30
    
    return {
        "sign": ZODIAC_SIGNS[sign_index],
        "degree": round(degree_in_sign, 2),
        "longitude": round(longitude, 2),
    }


def find_phase_event(jd_start: float, target_angle: float, direction: int = 1) -> float:

    current_angle = get_moon_sun_angle(jd_start)
    
    if direction == 1:
        angle_diff = (target_angle - current_angle) % 360
        if angle_diff == 0:
            angle_diff = 360
    else:
        angle_diff = -((current_angle - target_angle) % 360)
        if angle_diff == 0:
            angle_diff = -360
    
    # Moon moves ~12.2 degrees/day relative to Sun
    jd_estimate = jd_start + (angle_diff / 12.2)
    
    # Refine with iteration
    for _ in range(20):
        angle = get_moon_sun_angle(jd_estimate)
        diff = (target_angle - angle + 180) % 360 - 180
        
        if abs(diff) < 0.0001:
            break
        
        jd_estimate += diff / 12.2
    
    return jd_estimate


def get_current_phase(angle: float) -> dict:

    for i, phase in enumerate(LUNAR_PHASES):
        next_idx = (i + 1) % len(LUNAR_PHASES)
        start_angle = phase["angle"]
        end_angle = LUNAR_PHASES[next_idx]["angle"]
        
        if end_angle < start_angle:  
            if angle >= start_angle or angle < end_angle:
                return phase
        else:
            if start_angle <= angle < end_angle:
                return phase
    
    return LUNAR_PHASES[-1]


def get_lunar_day_info(lunar_day: int) -> dict:

    day_key = ((lunar_day - 1) % 30) + 1
    
    return LUNAR_DAY_MEANINGS.get(day_key, {
        "quality": "neutral",
        "description": "Follow your intuition"
    })


def get_lunar_info(dt: datetime) -> dict:

    if dt.tzinfo is None:
        raise ValueError("dt must be timezone-aware (UTC)")
    
    jd = julian_day_from_datetime(dt)
    angle = get_moon_sun_angle(jd)
    moon_position = get_moon_degree(jd)
    
    # Get current phase
    current_phase = get_current_phase(angle)
    
    # Calculate illumination percentage
    illumination = (1 - abs(180 - angle) / 180) * 100
    
    # Find previous New Moon to calculate lunar day
    jd_prev_new = find_phase_event(jd, 0, direction=-1)
    lunar_day = int(jd - jd_prev_new) + 1
    
    # Cap lunar day at 30
    if lunar_day > 30:
        lunar_day = 30
    
    # Get astrological meaning for this lunar day
    lunar_day_info = get_lunar_day_info(lunar_day)
    
    # Find previous major event
    prev_event = None
    prev_jd = 0
    for event_name in MAJOR_EVENTS:
        target = next(p["angle"] for p in LUNAR_PHASES if p["name"] == event_name)
        jd_event = find_phase_event(jd, target, direction=-1)
        if jd_event > prev_jd and jd_event < jd:
            prev_jd = jd_event
            prev_event = event_name
    
    # Find next major event
    next_event = None
    next_jd = float('inf')
    for event_name in MAJOR_EVENTS:
        target = next(p["angle"] for p in LUNAR_PHASES if p["name"] == event_name)
        jd_event = find_phase_event(jd, target, direction=1)
        if jd_event < next_jd and jd_event > jd:
            next_jd = jd_event
            next_event = event_name
    
    # Get moon sign at next event
    next_event_sign = get_moon_sign(next_jd) if next_jd != float('inf') else None
    
    return {
        "lunar_day": {
            "day": lunar_day,
            "quality": lunar_day_info["quality"],
            "description": lunar_day_info["description"],
        },
        "moon_sign": moon_position["sign"],
        "moon_position": moon_position,
        "current_phase": {
            "name": current_phase["name"],
            "angle": round(angle, 2),
            "illumination": round(illumination, 1),
        },
        "previous_event": {
            "name": prev_event,
            "datetime_utc": jd_to_datetime(prev_jd),
            "days_ago": round(jd - prev_jd, 1),
        } if prev_event else None,
        "next_event": {
            "name": next_event,
            "datetime_utc": jd_to_datetime(next_jd),
            "days_until": round(next_jd - jd, 1),
            "moon_sign": next_event_sign,
        } if next_event else None,
    }


def next_lunar_event(phase_name: str, start_dt: datetime) -> dict:

    valid_phases = [p["name"] for p in LUNAR_PHASES]
    if phase_name not in valid_phases:
        raise ValueError(f"Invalid phase. Use one of {valid_phases}")
    
    if start_dt.tzinfo is None:
        raise ValueError("start_dt must be timezone-aware (UTC)")
    
    jd_start = julian_day_from_datetime(start_dt)
    target_angle = next(p["angle"] for p in LUNAR_PHASES if p["name"] == phase_name)
    
    jd_event = find_phase_event(jd_start, target_angle, direction=1)
    event_dt = jd_to_datetime(jd_event)
    moon_sign = get_moon_sign(jd_event)
    
    return {
        "event": phase_name,
        "datetime_utc": event_dt,
        "jd": jd_event,
        "days_until": round(jd_event - jd_start, 2),
        "moon_sign": moon_sign,
    }