from flask import request
import swisseph as swe

from app.models.astrology_model import calculate_planets, sign_info, decimal_to_dms
from app.utils.time_utils import julian_day_from_local


def chart_planets_controller():
    year       = int(request.args["year"])
    month      = int(request.args["month"])
    day        = int(request.args["day"])
    hour       = int(request.args["hour"])
    minute     = int(request.args["minute"])
    tz_offset  = float(request.args["tz"])
    lat        = float(request.args["lat"])
    lon        = float(request.args["lon"])

    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )

    planets, _ = calculate_planets(jd)

    # Placidus house system
    cusps, ascmc = swe.houses(jd, lat, lon, b"P")

    asc_lon = float(ascmc[0])

    chart_planets = [
        {
            "name": name.capitalize(),
            "longitude": info["lon"],
            "sign": info["sign"],
            "degree": round(info["deg_in_sign"], 2),
            "dms": decimal_to_dms(info["deg_in_sign"]),
        }
        for name, info in planets.items()
    ]

    asc_info = sign_info(asc_lon)

    chart_planets.append({
        "name": "Ascendant",
        "longitude": asc_info["lon"],
        "sign": asc_info["sign"],
        "degree": round(asc_info["deg_in_sign"], 2),
        "dms": decimal_to_dms(asc_info["deg_in_sign"]),
    })

    house_cusps = []

    for index, cusp_lon in enumerate(cusps):
        cusp_info = sign_info(float(cusp_lon))

        house_cusps.append({
            "house": index + 1,
            "longitude": cusp_info["lon"],
            "sign": cusp_info["sign"],
            "degree": round(cusp_info["deg_in_sign"], 2),
            "dms": decimal_to_dms(cusp_info["deg_in_sign"]),
        })

    meta = {
        "local_time": local_dt.isoformat(),
        "utc_time": utc_dt.isoformat(),
        "jd": jd,
        "house_system": "Placidus",
    }

    return {
        "meta": meta,
        "chart_planets": chart_planets,
        "house_cusps": house_cusps,
    }