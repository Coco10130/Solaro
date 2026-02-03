from flask import request
import swisseph as swe

from app.models.astrology_model import get_planet_positions
from app.utils.time_utils import julian_day_from_local
from app.views.astrology_view import jsonify_planet_positions


def planet_positions_controller():
    year = int(request.args["year"])
    month = int(request.args["month"])
    day = int(request.args["day"])
    hour = int(request.args["hour"])
    minute = int(request.args["minute"])
    tz_offset = float(request.args["tz"])

    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )

    positions = get_planet_positions(jd)

    meta = {
        "local_time": local_dt.isoformat(),
        "utc_time": utc_dt.isoformat(),
        "system": "Tropical",
        "house_system": "Placidus",
    }

    return jsonify_planet_positions(meta=meta, positions=positions)