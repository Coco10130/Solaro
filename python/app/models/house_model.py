import swisseph as swe
from app.constants import SIGNS, ALL_PLANETS
from app.models.astrology_model import sign_info, norm360


# House system: Placidus (most widely used)
HOUSE_SYSTEM = b'P'

HOUSE_THEMES = {
    1: "SELF",
    2: "VALUES",
    3: "MIND",
    4: "HOME",
    5: "CREATIVITY",
    6: "HEALTH",
    7: "RELATIONSHIPS",
    8: "TRANSFORMATION",
    9: "PHILOSOPHY",
    10: "CAREER",
    11: "COMMUNITY",
    12: "SPIRITUALITY"
}

HOUSE_DESCRIPTIONS = {
    1: "Personality, appearance, self-presentation",
    2: "Money, possessions, values, self-worth",
    3: "Communication, siblings, short trips, learning",
    4: "Home, family, roots, emotional foundation",
    5: "Creativity, romance, children, self-expression",
    6: "Daily routine, health, work, service",
    7: "Partnerships, marriage, one-on-one relationships",
    8: "Shared resources, transformation, death and rebirth",
    9: "Higher education, travel, philosophy, beliefs",
    10: "Career, reputation, public image, achievements",
    11: "Friendships, groups, hopes, humanitarian causes",
    12: "Subconscious, spirituality, hidden matters, isolation"
}


def calculate_houses(jd, lat, lon):
    """
    Calculate house cusps using Swiss Ephemeris.
    
    Args:
        jd: Julian day number
        lat: Latitude (+ for North, - for South)
        lon: Longitude (+ for East, - for West)
    
    Returns:
        Dict with houses, ascendant, and midheaven
    """
    # Calculate houses using Placidus system
    cusps, ascmc = swe.houses(jd, lat, lon, HOUSE_SYSTEM)
    
    # NOTE: cusps is 0-indexed with 12 elements (cusps[0] to cusps[11])
    # cusps[0] = House 1, cusps[11] = House 12
    
    # Build house data
    houses = []
    for i in range(12):  # Loop from 0 to 11
        cusp_degree = cusps[i]
        house_sign_info = sign_info(cusp_degree)
        
        houses.append({
            "number": i + 1,  # House numbers are 1-12, not 0-11
            "cusp": round(cusp_degree, 6),
            "sign": house_sign_info["sign"],
            "deg_in_sign": house_sign_info["deg_in_sign"],
            "theme": HOUSE_THEMES[i + 1],
            "description": HOUSE_DESCRIPTIONS[i + 1],
            "element": house_sign_info["element"],
            "quality": house_sign_info["quality"]
        })
    
    return {
        "cusps": cusps,
        "houses": houses,
        "ascendant": {
            **sign_info(ascmc[0]),
            "degree": round(ascmc[0], 6)
        },
        "midheaven": {
            **sign_info(ascmc[1]),
            "degree": round(ascmc[1], 6)
        }
    }


def calculate_house_placements(jd, cusps):
    """
    Determine which planets are in which houses.
    
    Args:
        jd: Julian day number
        cusps: House cusps tuple from swe.houses() (0-indexed, 12 elements)
    
    Returns:
        List of houses with their planetary placements
    """
    # Calculate all planet positions
    planet_positions = {}
    for planet_name, planet_id in ALL_PLANETS.items():
        xx, _ = swe.calc_ut(jd, planet_id, swe.FLG_SPEED)
        planet_positions[planet_name] = float(xx[0])
    
    # Initialize houses with empty planet lists
    house_placements = []
    for i in range(12):  # 0 to 11
        house_placements.append({
            "number": i + 1,  # Display as 1-12
            "sign": SIGNS[int(cusps[i] // 30)],
            "theme": HOUSE_THEMES[i + 1],
            "planets": []
        })
    
    # Assign planets to houses
    for planet_name, planet_lon in planet_positions.items():
        house_num = get_house_number(planet_lon, cusps)
        
        planet_sign_info = sign_info(planet_lon)
        house_placements[house_num - 1]["planets"].append({
            "name": planet_name,
            "sign": planet_sign_info["sign"],
            "deg_in_sign": planet_sign_info["deg_in_sign"],
            "lon": planet_sign_info["lon"]
        })
    
    return house_placements


def get_house_number(planet_lon, cusps):
    """
    Determine which house a planet is in.
    
    Args:
        planet_lon: Planet's ecliptic longitude
        cusps: House cusps tuple (0-indexed, 12 elements)
               cusps[0] = House 1 cusp
               cusps[11] = House 12 cusp
    
    Returns:
        House number (1-12)
    """
    planet_lon = norm360(planet_lon)
    
    for i in range(12):  # 0 to 11
        cusp_start = norm360(cusps[i])
        
        # For the 12th house (i=11), the end is the 1st house cusp (cusps[0])
        # For all other houses, the end is the next house cusp
        if i == 11:
            cusp_end = norm360(cusps[0])  # 12th house ends at 1st house
        else:
            cusp_end = norm360(cusps[i + 1])
        
        # Check if planet is in this house
        if cusp_start <= cusp_end:
            # Normal case: house doesn't cross 0° Aries
            if cusp_start <= planet_lon < cusp_end:
                return i + 1  # Return house number (1-12)
        else:
            # Special case: house crosses 0° Aries
            if planet_lon >= cusp_start or planet_lon < cusp_end:
                return i + 1  # Return house number (1-12)
    
    # Fallback: if no house matched, return house 1
    return 1