from flask import Blueprint, jsonify
from app.controllers.cosmic_signals_controller import cosmic_signals

cosmic_signal_bp = Blueprint("cosmic_signal", __name__)

@cosmic_signal_bp.route("/cosmic-signals", methods=["GET"])
def cosmic_signals_route():
    try:
        return cosmic_signals()
    except Exception as e:
        return jsonify({"error": str(e)}), 500
