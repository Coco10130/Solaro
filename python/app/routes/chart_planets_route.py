from flask import Blueprint, jsonify
from app.controllers.chart_planets_controller import chart_planets_controller

chart_planets_bp = Blueprint("chart_planets", __name__)

@chart_planets_bp.route("/chart-planets", methods=["GET"])
def chart_planets():
    try:
        return chart_planets_controller()
    except Exception as e:
        return {"error": str(e)}, 500