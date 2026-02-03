from flask import Blueprint
from app.controllers.chart_controller import chart_basics_controller, zodiac_sign_controller
from app.controllers.natal_chart_controller import natal_chart_controller

chart_bp = Blueprint("chart", __name__)

@chart_bp.route("/natal-summary", methods=["GET"])
def natal_summary():
    try:
        return chart_basics_controller()
    except Exception as e:
        return {"error": str(e)}, 500
    
@chart_bp.route("/zodiac-sign", methods=["GET"])
def zodiac_sign():
    try:
        return zodiac_sign_controller()
    except Exception as e:
        return {"error": str(e)}, 500


@chart_bp.route("/natal-chart", methods=["GET"])
def natal_chart():
    try:
        return natal_chart_controller()
    except Exception as e:
        return {"error": str(e)}, 500