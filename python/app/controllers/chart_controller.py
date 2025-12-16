from flask import request
import swisseph as swe
from app.models.astrology_model import get_sign, sign_info, moon_phase
from app.utils.time_utils import julian_day_from_local, format_time, get_sunrise_sunset
from app.views.astrology_view import jsonify_chart


def chart_basics_controller():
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

    cusps, ascmc = swe.houses(jd, lat, lon, b'P')
    sun_xx, _ = swe.calc_ut(jd, swe.SUN)
    moon_xx, _ = swe.calc_ut(jd, swe.MOON)

    meta = {
        "local_time": local_dt.isoformat(),
        "utc_time": utc_dt.isoformat(),
        "jd": jd,
    }

    return jsonify_chart(
        meta,
        sign_info(float(sun_xx[0])),
        sign_info(float(moon_xx[0])),
        sign_info(float(ascmc[0]))
    )
