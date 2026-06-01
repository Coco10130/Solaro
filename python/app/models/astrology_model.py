import swisseph as swe
from app.constants import (
    SIGNS,
    SIGN_ELEMENTS,
    SIGN_QUALITIES,
    SIGN_RULERS,
    OUTER_PLANETS, CALCULATED_POINTS, SIGNS, ASPECTS, DAILY_PLANETS,
)
from app import config 

PLANET_ROLES = {
    "sun": "The Self",
    "moon": "Emotions",
    "mercury": "Communication",
    "venus": "Love",
    "mars": "Action",
    "jupiter": "Expansion",
    "saturn": "Discipline",
}


def decimal_to_dms(deg_in_sign):
    degrees = int(deg_in_sign)
    minutes_decimal = (deg_in_sign - degrees) * 60
    minutes = int(minutes_decimal)
    seconds = int((minutes_decimal - minutes) * 60)

    return f"{degrees:02d}° {minutes:02d}' {seconds:02d}\""


def get_planet_positions(jd):
    positions = []

    for name, pid in DAILY_PLANETS.items():
        xx, _ = swe.calc_ut(jd, pid, swe.FLG_SPEED)
        lon = float(xx[0])
        info = sign_info(lon)

        positions.append({
            "planet": name,
            "role": PLANET_ROLES[name],
            "sign": info["sign"],
            "dms": decimal_to_dms(info["deg_in_sign"]),
        })

    return positions


def norm360(x):
    return x % 360.0


def diff180(a, b):
    d = abs(norm360(a) - norm360(b))
    return 360 - d if d > 180 else d


def sign_info(lon):
    lon = norm360(lon)
    sign_index = int(lon // 30)
    sign = SIGNS[sign_index]

    return {
        "lon": round(lon, 6),
        "sign": sign,
        "deg_in_sign": round(lon % 30, 6),
        "element": SIGN_ELEMENTS[sign],
        "quality": SIGN_QUALITIES[sign],
        "ruler": SIGN_RULERS[sign],
    }


def get_sign(lon):
    return SIGNS[int(lon % 360 // 30)]


def moon_phase(jd):
    sun_lon = swe.calc_ut(jd, swe.SUN)[0][0]
    moon_lon = swe.calc_ut(jd, swe.MOON)[0][0]
    diff = (moon_lon - sun_lon) % 360

    if diff < 45:
        return "New Moon"
    elif diff < 90:
        return "Waxing Crescent"
    elif diff < 135:
        return "First Quarter"
    elif diff < 180:
        return "Waxing Gibbous"
    elif diff < 225:
        return "Full Moon"
    elif diff < 270:
        return "Waning Gibbous"
    elif diff < 315:
        return "Last Quarter"
    else:
        return "Waning Crescent"


def calculate_planets(jd):
    planets = {}
    longs = []
    for name, pid in DAILY_PLANETS.items():
        xx, _ = swe.calc_ut(jd, pid, swe.FLG_SPEED)
        lon = float(xx[0])
        planets[name] = sign_info(lon)
        longs.append((name, lon))
    return planets, longs


def calculate_aspects(longs):
    aspects = []
    for i in range(len(longs)):
        p1, l1 = longs[i]
        for j in range(i + 1, len(longs)):
            p2, l2 = longs[j]
            d = diff180(l1, l2)
            for asp, deg, orb in ASPECTS:
                if abs(d - deg) <= orb:
                    aspects.append({
                        "between": [p1, p2],
                        "aspect": asp,
                        "orb": round(abs(d - deg), 2),
                    })
                    break
    return aspects

def natal_summary(sun, moon, rising):

    return {
        "sign": rising['sign'],
        "title": f"{rising['sign']} Rising",
        "subtitle": f"Sun in {sun['sign']} • Moon in {moon['sign']}",
        "element": rising["element"],
        "quality": rising["quality"],
        "ruling_planet": rising["ruler"]
    }


def element_dominance(planets):
    """Count planets per element, return dominant + percentages."""
    counts = {"Fire": 0, "Earth": 0, "Air": 0, "Water": 0}

    for name, info in planets.items():
        counts[info["element"]] += 1

    total = sum(counts.values())
    dominant = max(counts, key=counts.get)

    percentages = {
        element: round((count / total) * 100)
        for element, count in counts.items()
    }

    return {
        "dominant": dominant,
        "percentages": percentages,
    }

def assign_planets_to_houses(cusps, planets):
    houses = {}

    for i in range(12):
        house_num = i + 1
        cusp_start = cusps[i]
        cusp_end = cusps[(i + 1) % 12]

        planets_in_house = []

        for name, info in planets.items():
            lon = info["lon"]

            # Handle the wrap-around at 360 -> 0
            if cusp_start < cusp_end:
                inside = cusp_start <= lon < cusp_end
            else:
                inside = lon >= cusp_start or lon < cusp_end

            if inside:
                planets_in_house.append(name)

        houses[house_num] = {
            "cusp_lon": round(cusp_start, 6),
            "sign": get_sign(cusp_start),
            "planets": planets_in_house,
        }

    return houses


def get_active_retrogrades(jd):
    """Check which planets are currently in retrograde based on speed."""
    RETROGRADE_PLANETS = {
        "mercury": swe.MERCURY,
        "venus":   swe.VENUS,
        "mars":    swe.MARS,
        "jupiter": swe.JUPITER,
        "saturn":  swe.SATURN,
        "uranus":  swe.URANUS,
        "neptune": swe.NEPTUNE,
        "pluto":   swe.PLUTO, 
    }

    retrogrades = []

    for name, pid in RETROGRADE_PLANETS.items():
        xx, _ = swe.calc_ut(jd, pid, swe.FLG_SPEED)
        speed = float(xx[3])  # negative speed = retrograde

        if speed < 0:
            retrogrades.append({
                "planet": name,
                "speed": round(speed, 6),
                "sign": get_sign(float(xx[0])),
            })

    return retrogrades

def calculate_outer_planets(jd):
    """Calculate positions of Uranus, Neptune, and Pluto."""
    planets = {}
    for name, pid in OUTER_PLANETS.items():
        xx, _ = swe.calc_ut(jd, pid, swe.FLG_SPEED)
        lon = float(xx[0])
        planets[name] = sign_info(lon)
    return planets


def calculate_lunar_nodes(jd):
    """
    Calculate North and South Node positions.
    
    North Node (True Node): Shows life direction and growth
    South Node: Always 180° opposite, shows past patterns
    """
    north_xx, _ = swe.calc_ut(jd, swe.TRUE_NODE, swe.FLG_SPEED)
    north_lon = float(north_xx[0])
    south_lon = (north_lon + 180) % 360
    
    return {
        "north_node": sign_info(north_lon),
        "south_node": sign_info(south_lon)
    }


def calculate_part_of_fortune(asc_lon, moon_lon, sun_lon, sun_house):
    is_day_chart = 7 <= sun_house <= 12
    
    if is_day_chart:
        pof_lon = (asc_lon + moon_lon - sun_lon) % 360
    else:
        pof_lon = (asc_lon + sun_lon - moon_lon) % 360
    
    return sign_info(pof_lon)


def calculate_chiron(jd):
    """
    Calculate Chiron position (the 'wounded healer' asteroid).
    
    Chiron represents our deepest wound and our greatest healing gift.
    """
    chiron_xx, _ = swe.calc_ut(jd, swe.CHIRON, swe.FLG_SPEED)
    chiron_lon = float(chiron_xx[0])
    return sign_info(chiron_lon)


def get_planet_house(planet_lon, house_cusps):
    """
    Determine which house a planet is in.
    
    Args:
        planet_lon: Planet's ecliptic longitude (0-360°)
        house_cusps: Tuple/list of 12 house cusp longitudes
    
    Returns:
        House number (1-12)
    """
    for i in range(12):
        cusp_start = house_cusps[i]
        cusp_end = house_cusps[(i + 1) % 12]
        
        # Handle zodiac wrap-around at 360° -> 0°
        if cusp_start < cusp_end:
            # Normal case: cusp doesn't cross 0°
            if cusp_start <= planet_lon < cusp_end:
                return i + 1
        else:
            # Crosses 0° Aries
            if planet_lon >= cusp_start or planet_lon < cusp_end:
                return i + 1
    
    return 1  # Fallback to 1st house


# Add to app/models/astrology_model.py if not already present

def calculate_all_planets_with_outer(jd):
    from app.constants import DAILY_PLANETS, OUTER_PLANETS
    
    planets = {}
    longs = []
    
    # Inner planets (Sun through Saturn)
    for name, pid in DAILY_PLANETS.items():
        xx, _ = swe.calc_ut(jd, pid, swe.FLG_SPEED)
        lon = float(xx[0])
        planets[name] = sign_info(lon)
        longs.append((name, lon))
    
    # Outer planets (Uranus, Neptune, Pluto)
    for name, pid in OUTER_PLANETS.items():
        xx, _ = swe.calc_ut(jd, pid, swe.FLG_SPEED)
        lon = float(xx[0])
        planets[name] = sign_info(lon)
        longs.append((name, lon))
    
    return planets, longs

def calculate_transits(natal_longs, transit_longs, limit=5):
    from app.constants import ASPECTS
    
    transits = []
    
    for transit_name, transit_lon in transit_longs:
        for natal_name, natal_lon in natal_longs:
            angle = diff180(transit_lon, natal_lon)
            
            for aspect_name, aspect_degree, orb in ASPECTS:
                if abs(angle - aspect_degree) <= orb:
                    transits.append({
                        "transit_planet": transit_name,
                        "natal_planet": natal_name,
                        "aspect": aspect_name,
                        "orb": round(abs(angle - aspect_degree), 2),
                    })
                    break
    
    # Sort by tightness (smaller orb = stronger transit)
    transits.sort(key=lambda x: x["orb"])
    
    return transits[:limit]

NATAL_ROLES = {
    "sun":        "The Self",
    "moon":       "Emotions",
    "mercury":    "Communication",
    "venus":      "Love",
    "mars":       "Action",
    "jupiter":    "Expansion",
    "saturn":     "Discipline",
    "uranus":     "Awakening",
    "neptune":    "Spirituality",
    "pluto":      "Transformation",
    "north_node": "Life Path",
    "south_node": "Past Patterns",
    "chiron":     "Healing",
    "lilith":     "Shadow Self",
    "ascendant":  "Rising Sign",
    "midheaven":  "Career & Legacy",
}

_EXTRA_POINTS = {
    "north_node": swe.TRUE_NODE,
    "chiron":     swe.CHIRON,
    "lilith":     swe.MEAN_APOG,
}


def get_natal_positions(jd, lat, lon, house_system=b"P"):
    from app.constants import DAILY_PLANETS, OUTER_PLANETS
    swe.set_ephe_path(config.EPHE_PATH) 

    ALL_PLANETS = {**DAILY_PLANETS, **OUTER_PLANETS}

    cusps, ascmc = swe.houses(jd, lat, lon, house_system)
    cusp_list    = list(cusps)

    def build_entry(name, raw_lon, speed):
        info = sign_info(raw_lon)
        return {
            "planet":       name,
            "role":         NATAL_ROLES.get(name, ""),
            "longitude":    info["lon"],
            "sign":         info["sign"],
            "degree":       round(info["deg_in_sign"], 2),
            "dms":          decimal_to_dms(info["deg_in_sign"]),
            "element":      info["element"],
            "quality":      info["quality"],
            "house":        get_planet_house(info["lon"], cusp_list),
            "isRetrograde": speed < 0,
            "speed":        round(speed, 6),
        }

    positions = []

    # ── Inner + outer planets ─────────────────────────────────────────────
    for name, pid in ALL_PLANETS.items():
        xx, _ = swe.calc_ut(jd, pid, swe.FLG_SPEED)
        positions.append(build_entry(name, float(xx[0]), float(xx[3])))

    # ── Calculated points (North Node, Chiron, Lilith) ────────────────────
    for name, pid in _EXTRA_POINTS.items():
        xx, _ = swe.calc_ut(jd, pid, swe.FLG_SPEED)
        positions.append(build_entry(name, float(xx[0]), float(xx[3])))

    # ── South Node — always 180° opposite North Node ──────────────────────
    north     = next(p for p in positions if p["planet"] == "north_node")
    south_lon = (north["longitude"] + 180) % 360
    s_info    = sign_info(south_lon)
    positions.append({
        "planet":       "south_node",
        "role":         NATAL_ROLES["south_node"],
        "longitude":    s_info["lon"],
        "sign":         s_info["sign"],
        "degree":       round(s_info["deg_in_sign"], 2),
        "dms":          decimal_to_dms(s_info["deg_in_sign"]),
        "element":      s_info["element"],
        "quality":      s_info["quality"],
        "house":        get_planet_house(s_info["lon"], cusp_list),
        "isRetrograde": True,
        "speed":        0,
    })

    # ── Ascendant ─────────────────────────────────────────────────────────
    asc_lon  = float(ascmc[0])
    asc_info = sign_info(asc_lon)
    positions.append({
        "planet":       "ascendant",
        "role":         NATAL_ROLES["ascendant"],
        "longitude":    asc_info["lon"],
        "sign":         asc_info["sign"],
        "degree":       round(asc_info["deg_in_sign"], 2),
        "dms":          decimal_to_dms(asc_info["deg_in_sign"]),
        "element":      asc_info["element"],
        "quality":      asc_info["quality"],
        "house":        1,
        "isRetrograde": False,
        "speed":        0,
    })

    # ── Midheaven (MC) ────────────────────────────────────────────────────
    mc_lon  = float(ascmc[1])
    mc_info = sign_info(mc_lon)
    positions.append({
        "planet":       "midheaven",
        "role":         NATAL_ROLES["midheaven"],
        "longitude":    mc_info["lon"],
        "sign":         mc_info["sign"],
        "degree":       round(mc_info["deg_in_sign"], 2),
        "dms":          decimal_to_dms(mc_info["deg_in_sign"]),
        "element":      mc_info["element"],
        "quality":      mc_info["quality"],
        "house":        10,
        "isRetrograde": False,
        "speed":        0,
    })

    # ── House cusps ───────────────────────────────────────────────────────
    house_cusps = []
    for i, cusp_lon in enumerate(cusp_list):
        c_info = sign_info(cusp_lon)
        house_cusps.append({
            "house":     i + 1,
            "longitude": round(cusp_lon, 6),
            "sign":      c_info["sign"],
            "degree":    round(c_info["deg_in_sign"], 2),
            "dms":       decimal_to_dms(c_info["deg_in_sign"]),
        })

    return positions, house_cusps

def get_natal_planet(jd, lat, lon, planet_name, house_system=b"P"):
    """
    Returns position data for a single planet only.
    Still computes all positions internally (required for house assignments)
    but filters before returning.
    """
    positions, _ = get_natal_positions(jd, lat, lon, house_system)

    planet = next(
        (p for p in positions if p["planet"] == planet_name),
        None
    )

    if planet is None:
        raise ValueError(f"Unknown planet: '{planet_name}'")

    return planet