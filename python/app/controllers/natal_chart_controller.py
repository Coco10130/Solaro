from flask import request
import swisseph as swe

from app.models.astrology_model import (
    sign_info,
    calculate_planets,
    calculate_aspects,
    element_dominance,
    assign_planets_to_houses,
    natal_summary,
)
from app.utils.time_utils import julian_day_from_local
from app.views.astrology_view import jsonify_natal_chart
from app.constants import HOUSE_LABELS


def natal_chart_controller():
    year = int(request.args["year"])
    month = int(request.args["month"])
    day = int(request.args["day"])
    hour = int(request.args["hour"])
    minute = int(request.args["minute"])
    tz_offset = float(request.args["tz"])
    lat = float(request.args["lat"])
    lon = float(request.args["lon"])

    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )

    # --- Big Three ---
    sun_lon = float(swe.calc_ut(jd, swe.SUN)[0][0])
    moon_lon = float(swe.calc_ut(jd, swe.MOON)[0][0])

    cusps, ascmc = swe.houses(jd, lat, lon, b"P")
    asc_lon = float(ascmc[0])

    sun = sign_info(sun_lon)
    moon = sign_info(moon_lon)
    ascendant = sign_info(asc_lon)

    # --- All planets + aspects ---
    planets, longs = calculate_planets(jd)
    aspects = calculate_aspects(longs)

    # --- Element dominance ---
    elements = element_dominance(planets)

    # --- House placements ---
    house_placements = assign_planets_to_houses(cusps, planets)

    # Attach label metadata from constants
    houses = {}
    for num, data in house_placements.items():
        houses[num] = {
            **data,
            "roman": HOUSE_LABELS[num]["roman"],
            "name": HOUSE_LABELS[num]["name"],
            "theme": HOUSE_LABELS[num]["theme"],
        }

    # --- Summary ---
    summary = natal_summary(sun, moon, ascendant)

    meta = {
        "local_time": local_dt.isoformat(),
        "utc_time": utc_dt.isoformat(),
        "jd": jd,
    }

    return jsonify_natal_chart(
        meta=meta,
        sun=sun,
        moon=moon,
        ascendant=ascendant,
        natal_summary=summary,
        planets=planets,
        aspects=aspects,
        houses=houses,
        elements=elements,
    )