from flask import Blueprint
from app.controllers.retrograde_controller import retrograde_controller

retrograde_bp = Blueprint("retrograde", __name__)

@retrograde_bp.route("/active-retrogrades", methods=["GET"])
def active_retrogrades():
    try:
        return retrograde_controller()
    except Exception as e:
        return {"error": str(e)}, 500