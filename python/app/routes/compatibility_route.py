from flask import Blueprint, jsonify
from app.controllers.compatibility_calculation_controller import compatibility_controller

compatibility_calculation_bp = Blueprint("compatibility_calculation", __name__)

@compatibility_calculation_bp.route("/compatibility-calculation", methods=["POST"])
def compatibility_calculation_route():
    try:
        return compatibility_controller()
    except Exception as e:
        return jsonify({"error": str(e)}), 500
