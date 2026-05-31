from flask import request
import swisseph as swe

from app.models.astrology_model import calculate_planets, sign_info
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

    _, ascmc = swe.houses(jd, lat, lon, b"P")
    asc_lon = float(ascmc[0])

    chart_planets = [
        {"name": name.capitalize(), "longitude": info["lon"]}
        for name, info in planets.items()
    ]
    chart_planets.append({"name": "Ascendant", "longitude": round(asc_lon, 6)})

    meta = {
        "local_time": local_dt.isoformat(),
        "utc_time":   utc_dt.isoformat(),
        "jd":         jd,
    }

    return {"meta": meta, "chart_planets": chart_planets}