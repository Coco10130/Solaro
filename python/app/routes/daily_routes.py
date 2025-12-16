from flask import Blueprint
from app.controllers.daily_controller import daily_astrology_controller

daily_bp = Blueprint("daily", __name__)

@daily_bp.route("/daily-astrology", methods=["GET"])
def daily_astrology():
    try:
        return daily_astrology_controller()
    except Exception as e:
        return {"error": str(e)}, 500
