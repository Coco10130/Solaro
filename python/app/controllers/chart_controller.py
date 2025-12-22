from flask import request, jsonify
import swisseph as swe

from app.models.astrology_model import sign_info, natal_summary
from app.utils.time_utils import julian_day_from_local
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

    sun_xx, _ = swe.calc_ut(jd, swe.SUN)
    moon_xx, _ = swe.calc_ut(jd, swe.MOON)

    _, ascmc = swe.houses(jd, lat, lon, b'P')
    asc_lon = float(ascmc[0])

    sun = sign_info(float(sun_xx[0]))
    moon = sign_info(float(moon_xx[0]))
    ascendant = sign_info(asc_lon)

    meta = {
        "local_time": local_dt.isoformat(),
        "utc_time": utc_dt.isoformat(),
        "jd": jd,
    }

    summary = natal_summary(sun, moon, ascendant)

    return jsonify_chart(
        meta=meta,
        sun=sun,
        moon=moon,
        ascendant=ascendant,
        natal_summary=summary
    )


def zodiac_sign_controller():
    year = int(request.args["year"])
    month = int(request.args["month"])
    day = int(request.args["day"])

    jd = swe.julday(year, month, day, 12.0)

    sun_xx, _ = swe.calc_ut(jd, swe.SUN)
    sun = sign_info(float(sun_xx[0]))

    # Return only what registration needs
    return jsonify({
        "user_sign": {
            "zodiac_sign": sun["sign"],
            "element": sun["element"],
            "quality": sun["quality"],
            "ruler": sun["ruler"],
        }
    })
