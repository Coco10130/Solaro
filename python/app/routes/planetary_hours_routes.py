"""
Planetary Hours Route

FILE: app/routes/planetary_hours_routes.py
ACTION: Replace your existing file with this one

CHANGES:
- Removed birth date parameters (year, month, day, hour, minute)
- Only requires: lat, lon, tz (optional)
"""
from flask import Blueprint, jsonify, request
from app.controllers.planetary_hours_controller import get_planetary_hours

planetary_hours_bp = Blueprint("planetary_hours", __name__)


@planetary_hours_bp.route("/planetary-hours", methods=["GET"])
def planetary_hours_route():
    """
    Get current planetary hours (7 planets starting from current hour).
    
    Query Parameters:
        lat (float): Latitude - REQUIRED
        lon (float): Longitude - REQUIRED
        tz (float): Timezone offset in hours (optional, default: 0)
    
    Example:
        GET /planetary-hours?lat=14.5995&lon=120.9842&tz=8
    
    Returns:
        JSON with current planetary hour and next 6 hours.
        Progress updates dynamically based on current time.
    """
    try:
        # Required parameters
        lat = float(request.args["lat"])
        lon = float(request.args["lon"])
        
        # Optional parameter
        tz_offset = float(request.args.get("tz", 0))
        
        result = get_planetary_hours(lat, lon, tz_offset)
        return jsonify(result)
    
    except KeyError as e:
        return jsonify({"error": f"Missing required parameter: {e}"}), 400
    except ValueError as e:
        return jsonify({"error": f"Invalid parameter value: {e}"}), 400
    except Exception as e:
        return jsonify({"error": str(e)}), 500