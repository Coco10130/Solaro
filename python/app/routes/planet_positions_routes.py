from flask import Blueprint, jsonify, request
from app.controllers.planet_positions_controller import planet_positions_controller

planet_positions_bp = Blueprint("planet_positions", __name__)


@planet_positions_bp.route("/planet-positions", methods=["GET"])
def planet_positions_route():
    try:
        return planet_positions_controller()

    except KeyError as e:
        return jsonify({"error": f"Missing required parameter: {e}"}), 400
    except ValueError as e:
        return jsonify({"error": f"Invalid parameter value: {e}"}), 400
    except Exception as e:
        return jsonify({"error": str(e)}), 500
