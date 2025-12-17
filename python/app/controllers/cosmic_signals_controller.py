from flask import Blueprint, jsonify, request
import swisseph as swe
from datetime import datetime
from app.models.astrology_model import get_sign, moon_phase

cosmic_bp = Blueprint("cosmic", __name__)

@cosmic_bp.route("/cosmic-signals", methods=["GET"])
def cosmic_signals():
    # Optional date params (fallback to today UTC)
    year = request.args.get("year", type=int)
    month = request.args.get("month", type=int)
    day = request.args.get("day", type=int)

    now = datetime.utcnow()
    year = year or now.year
    month = month or now.month
    day = day or now.day

    # Julian day at noon UTC (stable for daily signals)
    jd = swe.julday(year, month, day, 12.0)

    # Sun & Moon positions (geocentric)
    sun_lon = swe.calc_ut(jd, swe.SUN)[0][0]
    moon_lon = swe.calc_ut(jd, swe.MOON)[0][0]

    # Signs
    sun_sign = get_sign(sun_lon)
    moon_sign = get_sign(moon_lon)

    # Moon phase
    phase = moon_phase(jd)

    # Day ruler (traditional order, Monday = Moon)
    day_rulers = ["Moon", "Mars", "Mercury", "Jupiter", "Venus", "Saturn", "Sun"]
    weekday = datetime(year, month, day).weekday()

    return jsonify({
        "date": f"{year:04d}-{month:02d}-{day:02d}",
        "sun_sign": sun_sign,
        "moon_sign": moon_sign,
        "moon_phase": phase,
        "day_ruler": day_rulers[weekday],
    })
