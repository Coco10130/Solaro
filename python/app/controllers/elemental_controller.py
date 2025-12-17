import swisseph as swe
from app.models.astrology_model import get_sign, sign_info, moon_phase
from app.utils.time_utils import julian_day_from_local, format_time, get_sunrise_sunset
from app.constants import (
    ALL_PLANETS, PLANET_WEIGHTS, SIGN_ELEMENTS,
    ELEMENT_COLORS, ELEMENT_TRAITS
)

    
def get_elemental_balance(year, month, day, hour, minute, tz_offset, lat, lon):
    """Calculate elemental balance based on birth chart"""
    
    jd, local_dt, utc_dt = julian_day_from_local(year, month, day, hour, minute, tz_offset)
    
    cusps, ascmc = swe.houses(jd, lat, lon, b'P')
    ascendant_lon = float(ascmc[0])
    ascendant_sign = get_sign(ascendant_lon)
    
    elements = {"Fire": 0, "Earth": 0, "Air": 0, "Water": 0}
    planet_positions = []
    total_weight = 0
    
    for planet_name, planet_code in ALL_PLANETS.items():
        try:
            result = swe.calc_ut(jd, planet_code)
            longitude = float(result[0][0])
            sign = get_sign(longitude)
            element = SIGN_ELEMENTS[sign]
            weight = PLANET_WEIGHTS[planet_name]
            
            elements[element] += weight
            total_weight += weight
            
            planet_positions.append({
                "planet": planet_name,
                "sign": sign,
                "element": element,
                "longitude": round(longitude, 2),
                "deg_in_sign": round(longitude % 30, 2)
            })
        except:
            continue
    
    # Add ascendant weight
    asc_element = SIGN_ELEMENTS[ascendant_sign]
    elements[asc_element] += 3
    total_weight += 3
    
    # Convert to percentages
    element_percentages = {}
    for element, count in elements.items():
        percentage = int((count / total_weight) * 100) if total_weight > 0 else 25
        element_percentages[element] = percentage
    
    dominant_element = max(elements, key=elements.get)
    
    # Generate insight
    sorted_elements = sorted(element_percentages.items(), key=lambda x: x[1], reverse=True)
    secondary = sorted_elements[1][0]
    
    insights = {
        "Fire": "This creates a dynamic, passionate personality with natural leadership abilities.",
        "Earth": "This creates a grounded, practical personality with reliable nature.",
        "Air": "This creates an intellectual, communicative personality.",
        "Water": "This creates an intuitive, emotionally intelligent personality."
    }
    
    insight = f"Your chart shows strong {dominant_element} energy ({element_percentages[dominant_element]}%). {insights[dominant_element]} Balanced with {secondary} influences."
    
    tags = [ELEMENT_TRAITS[sorted_elements[0][0]][0], ELEMENT_TRAITS[sorted_elements[1][0]][0]]
    
    sun_lon = swe.calc_ut(jd, swe.SUN)[0][0]
    moon_lon = swe.calc_ut(jd, swe.MOON)[0][0]
    
    return {
        "meta": {
            "birth_date": local_dt.date().isoformat(),
            "birth_time": f"{hour:02d}:{minute:02d}",
            "utc_time": utc_dt.isoformat(),
            "location": {"lat": lat, "lon": lon},
            "jd": jd
        },
        "sun_sign": get_sign(sun_lon),
        "moon_sign": get_sign(moon_lon),
        "ascendant": ascendant_sign,
        "dominant_element": dominant_element,
        "tags": tags,
        "insight": insight,
        "elements": [
            {"name": "Fire", "percentage": element_percentages["Fire"], "color": ELEMENT_COLORS["Fire"]},
            {"name": "Earth", "percentage": element_percentages["Earth"], "color": ELEMENT_COLORS["Earth"]},
            {"name": "Air", "percentage": element_percentages["Air"], "color": ELEMENT_COLORS["Air"]},
            {"name": "Water", "percentage": element_percentages["Water"], "color": ELEMENT_COLORS["Water"]}
        ],
        "planet_positions": planet_positions
    }