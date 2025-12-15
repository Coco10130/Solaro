from flask import Blueprint, request
from app.utils.time_utils import julian_day_from_local
from app.models.astrology_model import sign_info
from app.views.astrology_view import jsonify_chart
import swisseph as swe

chart_bp = Blueprint("chart", __name__)

@chart_bp.route("/chart-basics", methods=["GET"])
def chart_basics():
    try:
        year = int(request.args["year"])
        month = int(request.args["month"])
        day = int(request.args["day"])
        hour = int(request.args["hour"])
        minute = int(request.args["minute"])
        tz_offset = float(request.args["tz"])
        lat = float(request.args["lat"])
        lon = float(request.args["lon"])

        jd, local_dt, utc_dt = julian_day_from_local(year, month, day, hour, minute, tz_offset)
        cusps, ascmc = swe.houses(jd, lat, lon, b'P')

        sun_xx, _ = swe.calc_ut(jd, swe.SUN)
        moon_xx, _ = swe.calc_ut(jd, swe.MOON)

        meta = {
            "local_time": local_dt.isoformat(),
            "utc_time": utc_dt.isoformat(),
            "jd": jd,
        }

        return jsonify_chart(meta, sign_info(float(sun_xx[0])),
                             sign_info(float(moon_xx[0])),
                             sign_info(float(ascmc[0])))

    except Exception as e:
        return {"error": str(e)}, 500
