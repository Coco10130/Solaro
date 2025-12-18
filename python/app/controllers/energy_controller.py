import swisseph as swe
from datetime import datetime, timedelta
from app.models.astrology_model import get_sign, sign_info, moon_phase
from app.utils.time_utils import julian_day_from_local, format_time, get_sunrise_sunset

def calculate_daily_energy(birth_jd, transit_jd):
    """Calculate energy based on birth chart vs current transits"""
    
    birth_sun = swe.calc_ut(birth_jd, swe.SUN)[0][0]
    birth_moon = swe.calc_ut(birth_jd, swe.MOON)[0][0]
    birth_mars = swe.calc_ut(birth_jd, swe.MARS)[0][0]
    
    transit_sun = swe.calc_ut(transit_jd, swe.SUN)[0][0]
    transit_moon = swe.calc_ut(transit_jd, swe.MOON)[0][0]
    transit_mars = swe.calc_ut(transit_jd, swe.MARS)[0][0]
    
    energy = 50
    
    # Sun aspects
    sun_diff = abs(transit_sun - birth_sun) % 360
    if sun_diff > 180:
        sun_diff = 360 - sun_diff
    
    if abs(sun_diff - 120) <= 8:
        energy += 20
    elif abs(sun_diff - 60) <= 6:
        energy += 15
    elif abs(sun_diff) <= 8:
        energy += 10
    elif abs(sun_diff - 90) <= 6:
        energy -= 10
    elif abs(sun_diff - 180) <= 8:
        energy -= 5
    
    # Moon aspects
    moon_diff = abs(transit_moon - birth_moon) % 360
    if moon_diff > 180:
        moon_diff = 360 - moon_diff
    
    if abs(moon_diff - 120) <= 8:
        energy += 15
    elif abs(moon_diff - 60) <= 6:
        energy += 10
    elif abs(moon_diff - 90) <= 6:
        energy -= 8
    
    # Mars aspects
    mars_diff = abs(transit_mars - birth_mars) % 360
    if mars_diff > 180:
        mars_diff = 360 - mars_diff
    
    if abs(mars_diff - 120) <= 8:
        energy += 15
    elif abs(mars_diff - 60) <= 6:
        energy += 10
    elif abs(mars_diff - 90) <= 6:
        energy -= 10
    
    return min(max(energy, 10), 100)


def get_weekly_energy(year, month, day, hour, minute, tz_offset):
    """Get personalized weekly energy forecast"""
    
    birth_jd, birth_local, birth_utc = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )
    
    birth_sun = swe.calc_ut(birth_jd, swe.SUN)[0][0]
    sun_sign = get_sign(birth_sun)
    
    today = datetime.now()
    days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
    
    weekly_forecast = []
    
    for i in range(7):
        forecast_date = today + timedelta(days=i)
        transit_jd = swe.julday(
            forecast_date.year,
            forecast_date.month,
            forecast_date.day,
            12.0
        )
        
        energy = calculate_daily_energy(birth_jd, transit_jd)
        
        weekly_forecast.append({
            "day": days[forecast_date.weekday()],
            "date": forecast_date.strftime("%Y-%m-%d"),
            "energy": energy
        })
    
    return {
        "sun_sign": sun_sign,
        "birth_date": f"{year}-{month:02d}-{day:02d}",
        "weekly_forecast": weekly_forecast
    }