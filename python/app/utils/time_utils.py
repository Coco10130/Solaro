from datetime import datetime, timedelta, timezone
import swisseph as swe

def julian_day_from_local(year, month, day, hour, minute, tz_offset):
    tzinfo = timezone(timedelta(hours=tz_offset))
    local_dt = datetime(year, month, day, hour, minute, 0, tzinfo=tzinfo)
    utc_dt = local_dt.astimezone(timezone.utc)
    ut = utc_dt.hour + utc_dt.minute / 60.0
    jd = swe.julday(utc_dt.year, utc_dt.month, utc_dt.day, ut)
    return jd, local_dt, utc_dt
