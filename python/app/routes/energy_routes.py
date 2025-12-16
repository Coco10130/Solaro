from flask import Blueprint, jsonify, request
from app.controllers.energy_controller import get_weekly_energy

energy_bp = Blueprint("energy", __name__)

@energy_bp.route("/weekly-energy", methods=["GET"])
def weekly_energy():
    try:
        year = int(request.args["year"])
        month = int(request.args["month"])
        day = int(request.args["day"])

         # Optional with defaults
        hour = int(request.args.get("hour", 12))      # Default noon
        minute = int(request.args.get("minute", 0))   # Default 0
        tz_offset = float(request.args.get("tz", 0))  # Default UTC
        
        result = get_weekly_energy(year, month, day, hour, minute, tz_offset)
        return jsonify(result)
    
    except KeyError as e:
        return jsonify({"error": f"Missing parameter: {e}"}), 400
    except Exception as e:
        return jsonify({"error": str(e)}), 500