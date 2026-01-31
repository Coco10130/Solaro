from flask import Blueprint
from app.controllers.house_controller import house_placements_controller

house_bp = Blueprint("house", __name__)

@house_bp.route("/house-placements", methods=["GET"])
def house_placements():

    try:
        return house_placements_controller()
    except Exception as e:
        return {"error": str(e)}, 500