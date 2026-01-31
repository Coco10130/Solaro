from flask import request
import swisseph as swe
from app.models.house_model import (
    calculate_houses,
    calculate_house_placements
)
from app.models.astrology_model import sign_info
from app.utils.time_utils import julian_day_from_local
from app.views.house_view import jsonify_houses


def house_placements_controller():
    """
    Calculate house placements for a natal chart.
    
    Required params:
        - year, month, day (birth date)
        - hour, minute (birth time)
        - lat, lon (birth location)
        - tz (timezone offset, default 0)
    """
    year = int(request.args["year"])
    month = int(request.args["month"])
    day = int(request.args["day"])
    hour = int(request.args["hour"])
    minute = int(request.args["minute"])
    lat = float(request.args["lat"])
    lon = float(request.args["lon"])
    tz_offset = float(request.args.get("tz", 0))

    # Calculate Julian Day from local time
    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )

    # Calculate house cusps and angles
    houses_data = calculate_houses(jd, lat, lon)
    
    # Calculate which planets are in which houses
    house_placements = calculate_house_placements(jd, houses_data["cusps"])

    # Metadata
    meta = {
        "date": local_dt.date().isoformat(),
        "time": local_dt.time().isoformat(),
        "utc_time": utc_dt.isoformat(),
        "location": {"lat": lat, "lon": lon},
        "jd": jd,
    }

    return jsonify_houses(
        meta,
        houses_data["houses"],
        houses_data["ascendant"],
        houses_data["midheaven"],
        house_placements
    )