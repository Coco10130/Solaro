from flask import request
import swisseph as swe

from app.models.astrology_model import get_planet_positions, get_natal_positions, get_natal_planet
from app.views.astrology_view import jsonify_planet_positions, jsonify_natal_positions, jsonify_natal_planet
from app.utils.time_utils import julian_day_from_local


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

def natal_positions_controller():
    year      = int(request.args["year"])
    month     = int(request.args["month"])
    day       = int(request.args["day"])
    hour      = int(request.args["hour"])
    minute    = int(request.args["minute"])
    tz_offset = float(request.args["tz"])
    lat       = float(request.args["lat"])   # birth latitude  ← new
    lon       = float(request.args["lon"])   # birth longitude ← new

    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )

    positions, house_cusps = get_natal_positions(jd, lat, lon)

    meta = {
        "local_time":   local_dt.isoformat(),
        "utc_time":     utc_dt.isoformat(),
        "system":       "Tropical",
        "house_system": "Placidus",
    }

    return jsonify_natal_positions(
        meta=meta,
        positions=positions,
        house_cusps=house_cusps,
    )

def natal_planet_controller():
    year       = int(request.args["year"])
    month      = int(request.args["month"])
    day        = int(request.args["day"])
    hour       = int(request.args["hour"])
    minute     = int(request.args["minute"])
    tz_offset  = float(request.args["tz"])
    lat        = float(request.args["lat"])
    lon        = float(request.args["lon"])
    planet     = request.args["planet"].lower().strip()   # e.g. "moon"

    jd, local_dt, utc_dt = julian_day_from_local(
        year, month, day, hour, minute, tz_offset
    )

    position = get_natal_planet(jd, lat, lon, planet)

    meta = {
        "local_time":   local_dt.isoformat(),
        "utc_time":     utc_dt.isoformat(),
        "system":       "Tropical",
        "house_system": "Placidus",
    }

    return jsonify_natal_planet(meta=meta, position=position)