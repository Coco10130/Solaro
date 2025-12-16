import swisseph as swe
from datetime import datetime, timedelta, timezone


def julian_day_from_local(year, month, day, hour, minute, tz_offset):
    tzinfo = timezone(timedelta(hours=tz_offset))
    local_dt = datetime(year, month, day, hour, minute, 0, tzinfo=tzinfo)
    utc_dt = local_dt.astimezone(timezone.utc)
    ut = utc_dt.hour + utc_dt.minute / 60.0
    jd = swe.julday(utc_dt.year, utc_dt.month, utc_dt.day, ut)
    return jd, local_dt, utc_dt


def get_sunrise_sunset(date, lat, lon):
    """Calculate sunrise and sunset using swisseph"""
    jd = swe.julday(date.year, date.month, date.day, 0)
    
    try:
        sunrise = swe.rise_trans(jd, swe.SUN, None, swe.FLG_SWIEPH, swe.CALC_RISE, [lon, lat, 0], 0, 0)
        sunset = swe.rise_trans(jd, swe.SUN, None, swe.FLG_SWIEPH, swe.CALC_SET, [lon, lat, 0], 0, 0)
        
        sunrise_hour = (sunrise[1][0] % 1) * 24
        sunset_hour = (sunset[1][0] % 1) * 24
        
        return sunrise_hour, sunset_hour
    except:
        return 6.0, 18.0


def format_time(hour):
    """Convert decimal hour to 12-hour format"""
    h = int(hour) % 24
    m = int((hour - int(hour)) * 60)
    period = "AM" if h < 12 else "PM"
    display_h = h if h <= 12 else h - 12
    if display_h == 0:
        display_h = 12
    return f"{display_h}:{m:02d} {period}"