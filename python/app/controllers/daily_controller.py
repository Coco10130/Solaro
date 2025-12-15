from flask import Blueprint, request
from app.utils.time_utils import julian_day_from_local
from app.models.astrology_model import calculate_planets, calculate_aspects, moon_phase, sign_info
from app.views.astrology_view import jsonify_daily
import swisseph as swe

daily_bp = Blueprint("daily", __name__)

@daily_bp.route("/daily-astrology", methods=["GET"])
def daily_astrology():
    try:
        year = int(request.args["year"])
        month = int(request.args["month"])
        day = int(request.args["day"])
        tz_offset = float(request.args.get("tz", 0))

        jd, local_dt, utc_dt = julian_day_from_local(year, month, day, 12, 0, tz_offset)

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

        return jsonify_daily(meta, sun, moon, moon_phase(jd), planets, aspects)

    except Exception as e:
        return {"error": str(e)}, 500
