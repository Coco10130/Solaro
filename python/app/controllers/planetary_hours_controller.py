import swisseph as swe
from datetime import datetime
from app.models.astrology_model import get_sign, sign_info, moon_phase
from app.utils.time_utils import julian_day_from_local, format_time, get_sunrise_sunset
from app.constants import PLANET_SEQUENCE, DAY_RULERS, PLANET_INFO


def calculate_personal_energy(planet, birth_jd, transit_jd):
    planet_codes = {
        "Sun": swe.SUN, "Moon": swe.MOON, "Mars": swe.MARS,
        "Mercury": swe.MERCURY, "Jupiter": swe.JUPITER,
        "Venus": swe.VENUS, "Saturn": swe.SATURN
    }
    
    base_energy = PLANET_INFO[planet]["base_energy"]
    
    if planet not in planet_codes:
        return base_energy
    
    birth_pos = swe.calc_ut(birth_jd, planet_codes[planet])[0][0]
    transit_pos = swe.calc_ut(transit_jd, planet_codes[planet])[0][0]
    
    diff = abs(transit_pos - birth_pos) % 360
    if diff > 180:
        diff = 360 - diff
    
    if abs(diff - 120) <= 8:
        base_energy = min(base_energy + 10, 100)
    elif abs(diff - 60) <= 6:
        base_energy = min(base_energy + 5, 100)
    elif abs(diff - 90) <= 6:
        base_energy = max(base_energy - 10, 20)
    
    return base_energy


def get_planetary_hours(birth_year, birth_month, birth_day, birth_hour, birth_minute, tz_offset, lat, lon):
    """Get personalized planetary hours"""
    
    birth_jd, birth_local, birth_utc = julian_day_from_local(
        birth_year, birth_month, birth_day, birth_hour, birth_minute, tz_offset
    )
    
    birth_sun = swe.calc_ut(birth_jd, swe.SUN)[0][0]
    sun_sign = get_sign(birth_sun)
    
    today = datetime.now()
    today_jd = swe.julday(today.year, today.month, today.day, 12.0)
    
    sunrise, sunset = get_sunrise_sunset(today, lat, lon)
    
    day_length = sunset - sunrise
    night_length = 24 - day_length
    day_hour_length = day_length / 12
    night_hour_length = night_length / 12
    
    weekday = today.weekday()
    day_ruler = DAY_RULERS[weekday]
    start_index = PLANET_SEQUENCE.index(day_ruler)
    
    planetary_hours = []
    
    # Day hours
    for i in range(12):
        planet_index = (start_index + i) % 7
        planet = PLANET_SEQUENCE[planet_index]
        
        start_time = sunrise + (i * day_hour_length)
        end_time = start_time + day_hour_length
        
        energy = calculate_personal_energy(planet, birth_jd, today_jd)
        
        planetary_hours.append({
            "planet": planet,
            "icon": PLANET_INFO[planet]["icon"],
            "color": PLANET_INFO[planet]["color"],
            "time_range": f"{format_time(start_time)}-{format_time(end_time)}",
            "energy": energy,
            "is_day_hour": True
        })
    
    # Night hours
    for i in range(12):
        planet_index = (start_index + 12 + i) % 7
        planet = PLANET_SEQUENCE[planet_index]
        
        start_time = sunset + (i * night_hour_length)
        if start_time >= 24:
            start_time -= 24
        end_time = start_time + night_hour_length
        
        energy = calculate_personal_energy(planet, birth_jd, today_jd)
        
        planetary_hours.append({
            "planet": planet,
            "icon": PLANET_INFO[planet]["icon"],
            "color": PLANET_INFO[planet]["color"],
            "time_range": f"{format_time(start_time)}-{format_time(end_time)}",
            "energy": energy,
            "is_day_hour": False
        })
    
    # Get current and upcoming hours
    current_hour = planetary_hours[0]
    upcoming_hours = planetary_hours[:6]
    
    return {
        "meta": {
            "date": today.strftime("%Y-%m-%d"),
            "sun_sign": sun_sign,
            "birth_date": f"{birth_year}-{birth_month:02d}-{birth_day:02d}",
            "location": {"lat": lat, "lon": lon},
            "sunrise": format_time(sunrise),
            "sunset": format_time(sunset)
        },
        "day_ruler": day_ruler,
        "current_planetary_hour": current_hour,
        "upcoming_hours": upcoming_hours,
        "all_hours": planetary_hours
    }
