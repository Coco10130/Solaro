from flask import request
import swisseph as swe
from app.models.astrology_model import get_sign, sign_info, moon_phase
from app.utils.time_utils import julian_day_from_local, format_time, get_sunrise_sunset
from app.models.astrology_model import (
    calculate_planets,
    calculate_aspects,
    moon_phase,
    sign_info
)
from app.views.astrology_view import jsonify_daily


def daily_astrology_controller():
    year = int(request.args["year"])
    month = int(request.args["month"])
    day = int(request.args["day"])
    tz_offset = float(request.args.get("tz", 0))

    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, 12, 0, tz_offset
    )

    sun_xx, _ = swe.calc_ut(jd, swe.SUN, swe.FLG_SPEED)
    moon_xx, _ = swe.calc_ut(jd, swe.MOON, swe.FLG_SPEED)

    sun = sign_info(float(sun_xx[0]))
    moon = sign_info(float(moon_xx[0]))

    planets, longs = calculate_planets(jd)
    aspects = calculate_aspects(longs)

    meta = {
        "date": local_dt.date().isoformat(),
        "utc_time": utc_dt.isoformat(),
        "jd": jd,
    }

    return jsonify_daily(
        meta,
        sun,
        moon,
        moon_phase(jd),
        planets,
        aspects
    )
