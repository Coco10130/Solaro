from flask import request
import swisseph as swe

from app.models.astrology_model import (
    sign_info,
    calculate_all_planets_with_outer,
    calculate_aspects,
    calculate_lunar_nodes,
    calculate_part_of_fortune,
    calculate_chiron,
    get_planet_house,
)
from app.utils.time_utils import julian_day_from_local
from app.views.astrology_view import jsonify_aspects_and_points


# Aspect type classification
ASPECT_TYPES = {
    "conjunction": "neutral",
    "sextile": "harmonious",
    "square": "tension",
    "trine": "harmonious",
    "quincunx": "neutral",
    "opposition": "tension",
}


def aspects_and_points_controller():
    # Set ephemeris path
    from app.config import EPHE_PATH
    swe.set_ephe_path(EPHE_PATH)
    
    year = int(request.args["year"])
    month = int(request.args["month"])
    day = int(request.args["day"])
    hour = int(request.args["hour"])
    minute = int(request.args["minute"])
    tz_offset = float(request.args["tz"])
    lat = float(request.args["lat"])
    lon = float(request.args["lon"])
    
    # Optional limit parameter (default: 3)
    limit = int(request.args.get("limit", 3))

    # Calculate Julian Day
    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )

    # Get houses (needed for Part of Fortune calculation)
    house_cusps, ascmc = swe.houses(jd, lat, lon, b'P')
    asc_lon = float(ascmc[0])
    
    # Calculate Sun and Moon for Part of Fortune
    sun_xx, _ = swe.calc_ut(jd, swe.SUN)
    moon_xx, _ = swe.calc_ut(jd, swe.MOON)
    sun_info = sign_info(float(sun_xx[0]))
    moon_info = sign_info(float(moon_xx[0]))

    # ========================================
    # ASPECTS CALCULATION
    # ========================================
    
    # Calculate all planets (including outer planets for complete aspects)
    planets, longs = calculate_all_planets_with_outer(jd)
    
    # Calculate aspects
    all_aspects = calculate_aspects(longs)
    
    # Sort aspects by strength (tighter orb = stronger)
    all_aspects.sort(key=lambda x: x["orb"])
    
    # Take only top N aspects for the UI
    top_aspects = all_aspects[:limit]
    
    # Format aspects for UI
    formatted_aspects = []
    for aspect in top_aspects:
        formatted_aspects.append({
            "aspect": aspect["aspect"],
            "between": aspect["between"],
            "orb": aspect["orb"],
            "orb_display": f"Orb {format_orb(aspect['orb'])}",
            "description": format_aspect_description(
                aspect["between"][0], 
                aspect["aspect"], 
                aspect["between"][1]
            ),
            "type": ASPECT_TYPES.get(aspect["aspect"], "neutral")
        })
    
    # ========================================
    # CALCULATED POINTS
    # ========================================
    
    # Lunar Nodes
    nodes = calculate_lunar_nodes(jd)
    
    # Part of Fortune
    sun_house = get_planet_house(sun_info["lon"], house_cusps)
    part_of_fortune = calculate_part_of_fortune(
        asc_lon, 
        moon_info["lon"], 
        sun_info["lon"],
        sun_house
    )
    
    # Format calculated points for UI (only Part of Fortune and South Node)
    calculated_points = [
        {
            "point": "part_of_fortune",
            "label": "PART OF FORTUNE",
            "sign": part_of_fortune["sign"],
            "degree": round(part_of_fortune["deg_in_sign"], 2)
        },
        {
            "point": "south_node",
            "label": "SOUTH NODE",
            "sign": nodes["south_node"]["sign"],
            "degree": round(nodes["south_node"]["deg_in_sign"], 2)
        }
    ]
    
    # Metadata
    meta = {
        "local_time": local_dt.isoformat(),
        "utc_time": utc_dt.isoformat(),
        "jd": jd,
        "total_aspects": len(all_aspects),
        "showing_aspects": len(formatted_aspects)
    }

    return jsonify_aspects_and_points(
        meta=meta,
        aspects=formatted_aspects,
        calculated_points=calculated_points
    )


def format_orb(orb):
    """Format orb value like '1°23'' """
    degrees = int(orb)
    minutes = int((orb - degrees) * 60)
    return f"{degrees}°{minutes:02d}'"


def format_aspect_description(planet1, aspect, planet2):
    """
    Create aspect description like 'Sun Trine Moon' or 'Venus Square Mars'.
    """
    p1 = planet1.capitalize()
    p2 = planet2.capitalize()
    asp = aspect.capitalize()
    
    return f"{p1} {asp} {p2}"