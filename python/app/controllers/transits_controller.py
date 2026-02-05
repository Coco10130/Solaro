from flask import request
from datetime import datetime
import swisseph as swe

from app.models.astrology_model import (
    calculate_all_planets_with_outer,
    calculate_transits,
)
from app.utils.time_utils import julian_day_from_local
from app.views.astrology_view import jsonify_transits


# Aspect type classification
ASPECT_TYPES = {
    "conjunction": "neutral",
    "sextile": "harmonious",
    "square": "tension",
    "trine": "harmonious",
    "quincunx": "neutral",
    "opposition": "tension",
}


def transits_controller():
    """
    Calculate current transits to user's natal chart.
    
    Required params:
    - natal_year, natal_month, natal_day, natal_hour, natal_minute
    - natal_tz, lat, lon
    
    Optional params:
    - transit_year, transit_month, transit_day (defaults to today)
    - limit (default: 5)
    """
    # Set ephemeris path
    from app.config import EPHE_PATH
    swe.set_ephe_path(EPHE_PATH)
    
    # ========================================
    # NATAL CHART (User's Birth Data)
    # ========================================
    natal_year = int(request.args["year"])
    natal_month = int(request.args["month"])
    natal_day = int(request.args["day"])
    natal_hour = int(request.args["hour"])
    natal_minute = int(request.args["minute"])
    natal_tz = float(request.args["tz"])
    
    # Calculate natal planets
    natal_jd, _, _ = julian_day_from_local(
        natal_year, natal_month, natal_day,
        natal_hour, natal_minute, natal_tz
    )
    natal_planets, natal_longs = calculate_all_planets_with_outer(natal_jd)
    
    # ========================================
    # TRANSIT CHART (Current Sky)
    # ========================================
    now = datetime.now()
    transit_year = int(request.args.get("transit_year", now.year))
    transit_month = int(request.args.get("transit_month", now.month))
    transit_day = int(request.args.get("transit_day", now.day))
    transit_hour = int(request.args.get("transit_hour", 12))
    transit_minute = int(request.args.get("transit_minute", 0))
    transit_tz = float(request.args.get("transit_tz", natal_tz))
    
    # Optional limit
    limit = int(request.args.get("limit", 5))
    
    # Calculate transiting planets
    transit_jd, transit_dt, _ = julian_day_from_local(
        transit_year, transit_month, transit_day,
        transit_hour, transit_minute, transit_tz
    )
    transit_planets, transit_longs = calculate_all_planets_with_outer(transit_jd)
    
    # ========================================
    # CALCULATE TRANSITS
    # ========================================
    all_transits = calculate_transits(natal_longs, transit_longs, limit)
    
    # Format for UI
    formatted_transits = []
    for transit in all_transits:
        formatted_transits.append({
            "transit_planet": transit["transit_planet"],
            "natal_planet": transit["natal_planet"],
            "aspect": transit["aspect"],
            "orb": transit["orb"],
            "orb_display": f"Orb {format_orb(transit['orb'])}",
            "description": format_transit_description(
                transit["transit_planet"],
                transit["aspect"],
                transit["natal_planet"]
            ),
            "type": ASPECT_TYPES.get(transit["aspect"], "neutral")
        })
    
    # Metadata
    meta = {
        "transit_date": transit_dt.date().isoformat(),
        "transit_time": transit_dt.isoformat(),
        "is_today": (transit_year, transit_month, transit_day) == 
                   (now.year, now.month, now.day),
        "total_transits": len(all_transits),
    }
    
    return jsonify_transits(
        meta=meta,
        transits=formatted_transits
    )


def format_orb(orb):
    """Format orb value like '1°23'' """
    degrees = int(orb)
    minutes = int((orb - degrees) * 60)
    return f"{degrees}°{minutes:02d}'"


def format_transit_description(transit_planet, aspect, natal_planet):
    t = transit_planet.capitalize()
    a = aspect.capitalize()
    n = natal_planet.capitalize()
    
    return f"Transit {t} {a} Natal {n}"