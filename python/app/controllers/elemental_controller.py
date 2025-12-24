import swisseph as swe
from app.models.astrology_model import get_sign
from app.utils.time_utils import julian_day_from_local
from app.constants import (
    ALL_PLANETS,
    PLANET_WEIGHTS,
    SIGN_ELEMENTS,
    ELEMENT_COLORS,
    ELEMENT_TRAITS,
)
from app.helpers.balance_tips_helper import (
    build_element_distribution,
    get_weak_elements,
    get_overexpressed_elements,
    calculate_element_gap,
    determine_balance_focus,
)


def get_elemental_balance(year, month, day, hour, minute, tz_offset, lat, lon):
    """Calculate elemental balance based on birth chart"""

    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )

    # ---------------- ASCENDANT ----------------
    cusps, ascmc = swe.houses(jd, lat, lon, b"P")
    ascendant_lon = float(ascmc[0])
    ascendant_sign = get_sign(ascendant_lon)

    # ---------------- INITIAL COUNTERS ----------------
    elements = {"Fire": 0.0, "Earth": 0.0, "Air": 0.0, "Water": 0.0}
    planet_positions = []
    total_weight = 0.0

    # ---------------- PLANET POSITIONS ----------------
    for planet_name, planet_code in ALL_PLANETS.items():
        try:
            result = swe.calc_ut(jd, planet_code)
            longitude = float(result[0][0])
            sign = get_sign(longitude)
            element = SIGN_ELEMENTS[sign]
            weight = float(PLANET_WEIGHTS[planet_name])

            elements[element] += weight
            total_weight += weight

            planet_positions.append({
                "planet": planet_name,
                "sign": sign,
                "element": element,
                "longitude": round(longitude, 2),
                "deg_in_sign": round(longitude % 30, 2),
            })
        except Exception:
            continue

    # ---------------- ASCENDANT WEIGHT ----------------
    asc_element = SIGN_ELEMENTS[ascendant_sign]
    asc_weight = 3.0
    elements[asc_element] += asc_weight
    total_weight += asc_weight

    # ---------------- NORMALIZED PERCENTAGES ----------------
    if total_weight == 0:
        element_percentages = {
            "Fire": 25,
            "Earth": 25,
            "Air": 25,
            "Water": 25,
        }
    else:
        raw_percentages = {
            element: (count / total_weight) * 100
            for element, count in elements.items()
        }

        element_percentages = {
            element: int(round(percent))
            for element, percent in raw_percentages.items()
        }

        # Fix rounding drift to ensure sum = 100
        difference = 100 - sum(element_percentages.values())
        if difference != 0:
            dominant = max(elements, key=elements.get)
            element_percentages[dominant] += difference

    # ---------------- DOMINANT & SECONDARY ----------------
    dominant_element = max(elements, key=elements.get)
    sorted_elements = sorted(
        element_percentages.items(), key=lambda x: x[1], reverse=True
    )
    secondary_element = sorted_elements[1][0]

    # ---------------- INSIGHT TEXT ----------------
    insights = {
        "Fire": "This creates a dynamic, passionate personality with natural leadership abilities.",
        "Earth": "This creates a grounded, practical personality with reliable nature.",
        "Air": "This creates an intellectual, communicative personality.",
        "Water": "This creates an intuitive, emotionally intelligent personality.",
    }

    insight = (
        f"Your chart shows strong {dominant_element} energy "
        f"({element_percentages[dominant_element]}%). "
        f"{insights[dominant_element]} "
        f"Balanced with {secondary_element} influences."
    )

    tags = [
        ELEMENT_TRAITS[dominant_element][0],
        ELEMENT_TRAITS[secondary_element][0],
    ]

    # ---------------- SUN & MOON ----------------
    sun_lon = swe.calc_ut(jd, swe.SUN)[0][0]
    moon_lon = swe.calc_ut(jd, swe.MOON)[0][0]

    # ---------------- FINAL RESPONSE ----------------
    return {
        "meta": {
            "birth_date": local_dt.date().isoformat(),
            "birth_time": f"{hour:02d}:{minute:02d}",
            "utc_time": utc_dt.isoformat(),
            "location": {"lat": lat, "lon": lon},
            "jd": jd,
        },
        "sun_sign": get_sign(sun_lon),
        "moon_sign": get_sign(moon_lon),
        "ascendant": ascendant_sign,
        "dominant_element": dominant_element,
        "tags": tags,
        "insight": insight,
        "elements": [
            {
                "element": element,
                "percent": element_percentages[element],
                "color": ELEMENT_COLORS[element],
            }
            for element in ["Fire", "Earth", "Air", "Water"]
        ],
        "planet_positions": planet_positions,
    }


def generate_balance_tips_signals(elemental_balance_data):
    if not elemental_balance_data or "elements" not in elemental_balance_data:
        raise ValueError("Invalid elemental balance payload")

    distribution = build_element_distribution(
        elemental_balance_data["elements"]
    )

    weak_elements = get_weak_elements(distribution)
    overexpressed_elements = get_overexpressed_elements(distribution)
    element_gap = calculate_element_gap(distribution)

    return {
        "dominant_element": elemental_balance_data.get("dominant_element"),
        "weak_elements": weak_elements,
        "overexpressed_elements": overexpressed_elements,
        "balance_focus": determine_balance_focus(
            weak_elements, overexpressed_elements
        ),
        "element_gap": element_gap,
        "moon_sign": elemental_balance_data.get("moon_sign"),
        "ascendant": elemental_balance_data.get("ascendant"),
        "element_distribution": distribution,
    }