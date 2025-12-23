from flask import Blueprint, jsonify
from app.controllers.lunar_event_controller import lunar_info_controller

lunar_event_bp = Blueprint("lunar_event", __name__)

@lunar_event_bp.route("/lunar-event", methods=["GET"])
def lunar_event_route():
    try:
        return lunar_info_controller()
    except Exception as e:
        return jsonify({"error": str(e)}), 500
