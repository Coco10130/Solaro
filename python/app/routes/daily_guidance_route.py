from flask import Blueprint, jsonify
from app.controllers.daily_guidance_controller import daily_guidance_controller

daily_guidance_bp = Blueprint("daily_guidance", __name__)

@daily_guidance_bp.route("/daily-guidance", methods=["GET"])
def daily_guidance():
    try:
        return daily_guidance_controller()
    except Exception as e:
        return jsonify({"error": str(e)}), 500
