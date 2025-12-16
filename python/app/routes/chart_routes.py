from flask import Blueprint
from app.controllers.chart_controller import chart_basics_controller

chart_bp = Blueprint("chart", __name__)

@chart_bp.route("/chart-basics", methods=["GET"])
def chart_basics():
    try:
        return chart_basics_controller()
    except Exception as e:
        return {"error": str(e)}, 500
