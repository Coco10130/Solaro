import swisseph as swe
from app.constants import SIGNS, ASPECTS, DAILY_PLANETS
from app.constants import (
    SIGNS,
    SIGN_ELEMENTS,
    SIGN_QUALITIES,
    SIGN_RULERS,
)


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