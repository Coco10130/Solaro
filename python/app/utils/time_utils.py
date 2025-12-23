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

def lighten_hex_color(hex_color, factor=0.45):
    """Lighten a hex color by mixing with white."""
    hex_color = hex_color.lstrip("#")
    r = int(hex_color[0:2], 16)
    g = int(hex_color[2:4], 16)
    b = int(hex_color[4:6], 16)
    r = int(r + (255 - r) * factor)
    g = int(g + (255 - g) * factor)
    b = int(b + (255 - b) * factor)
    return f"#{r:02X}{g:02X}{b:02X}"


def normalize_hour(hour):
    """Normalize hour to 0-24 range."""
    while hour >= 24:
        hour -= 24
    while hour < 0:
        hour += 24
    return hour


def is_time_in_range(now, start, end):
    """Check if now is within start-end, handling midnight crossing."""
    start = normalize_hour(start)
    end = normalize_hour(end)
    now = normalize_hour(now)
    
    if start <= end:
        return start <= now < end
    else:
        return now >= start or now < end


def get_progress_in_hour(now, start, duration):
    """Calculate progress (0.0 to 1.0) within the current hour."""
    start = normalize_hour(start)
    now = normalize_hour(now)
    
    elapsed = now - start
    if elapsed < 0:
        elapsed += 24
    
    progress = elapsed / duration
    return min(max(progress, 0.0), 1.0)

def lighten_hex_color(hex_color, factor=0.45):
    """
    Lighten a hex color by mixing with white.
    
    Args:
        hex_color: Hex color string (e.g., "#FF6B6B")
        factor: 0.0 = original, 1.0 = white
    
    Returns:
        Lightened hex color string
    """
    hex_color = hex_color.lstrip("#")
    r = int(hex_color[0:2], 16)
    g = int(hex_color[2:4], 16)
    b = int(hex_color[4:6], 16)
    r = int(r + (255 - r) * factor)
    g = int(g + (255 - g) * factor)
    b = int(b + (255 - b) * factor)
    return f"#{r:02X}{g:02X}{b:02X}"


def normalize_hour(hour):
    """
    Normalize hour to 0-24 range.
    
    Args:
        hour: Hour value (can be negative or > 24)
    
    Returns:
        Hour normalized to 0-24 range
    """
    while hour >= 24:
        hour -= 24
    while hour < 0:
        hour += 24
    return hour


def is_time_in_range(now, start, end):
    """
    Check if current time is within start-end range.
    Handles midnight crossing correctly.
    
    Args:
        now: Current time as decimal hour
        start: Start time as decimal hour
        end: End time as decimal hour
    
    Returns:
        True if now is within range
    """
    start = normalize_hour(start)
    end = normalize_hour(end)
    now = normalize_hour(now)
    
    if start <= end:
        return start <= now < end
    else:
        # Crosses midnight
        return now >= start or now < end


def get_progress_in_hour(now, start, duration):
    """
    Calculate progress (0.0 to 1.0) within the current planetary hour.
    
    Args:
        now: Current time as decimal hour
        start: Hour start time as decimal hour
        duration: Hour duration in decimal hours
    
    Returns:
        Progress as float between 0.0 and 1.0
    """
    start = normalize_hour(start)
    now = normalize_hour(now)
    
    elapsed = now - start
    if elapsed < 0:
        elapsed += 24
    
    progress = elapsed / duration
    return min(max(progress, 0.0), 1.0)


def calculate_time_details(progress, duration):
    """
    Calculate elapsed and remaining time from progress.
    
    Args:
        progress: Progress as float (0.0 to 1.0)
        duration: Total duration in decimal hours
    
    Returns:
        Dict with elapsed/remaining in minutes and seconds
    """
    total_seconds = duration * 3600
    elapsed_seconds = int(progress * total_seconds)
    remaining_seconds = int(total_seconds - elapsed_seconds)
    
    return {
        "elapsed_minutes": elapsed_seconds // 60,
        "elapsed_seconds": elapsed_seconds,
        "remaining_minutes": remaining_seconds // 60,
        "remaining_seconds": remaining_seconds,
    }
