from flask import Blueprint, jsonify, request
from app.controllers.elemental_controller import get_elemental_balance

elemental_bp = Blueprint("elemental", __name__)

@elemental_bp.route("/elemental-balance", methods=["GET"])
def elemental_balance():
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
        
        result = get_elemental_balance(year, month, day, hour, minute, tz_offset, lat, lon)
        return jsonify(result)
    
    except KeyError as e:
        return jsonify({"error": f"Missing parameter: {e}"}), 400
    except Exception as e:
        return jsonify({"error": str(e)}), 500