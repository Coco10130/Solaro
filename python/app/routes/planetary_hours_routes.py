from flask import Blueprint, jsonify, request
from app.controllers.planetary_hours_controller import get_planetary_hours

planetary_hours_bp = Blueprint("planetary_hours", __name__)

@planetary_hours_bp.route("/planetary-hours", methods=["GET"])
def planetary_hours_route():
    try:
        # Required - birth date
        year = int(request.args["year"])
        month = int(request.args["month"])
        day = int(request.args["day"])
        
        # Required - birth location
        lat = float(request.args["lat"])
        lon = float(request.args["lon"])
        
        # Optional with defaults
        hour = int(request.args.get("hour", 12))
        minute = int(request.args.get("minute", 0))
        tz_offset = float(request.args.get("tz", 0))
        
        result = get_planetary_hours(year, month, day, hour, minute, tz_offset, lat, lon)
        return jsonify(result)
    
    except KeyError as e:
        return jsonify({"error": f"Missing parameter: {e}"}), 400
    except Exception as e:
        return jsonify({"error": str(e)}), 500