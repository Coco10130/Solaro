from flask import Blueprint, jsonify, request
from app.controllers.aspects_points_controller import aspects_and_points_controller
from app.views.astrology_view import jsonify_error 

aspects_points_bp = Blueprint("aspect_points", __name__)

@aspects_points_bp.route("/aspects-points", methods=["GET"])
def aspects_and_points():
    """
    GET /aspects-and-points
    
    Query params: year, month, day, hour, minute, tz, lat, lon
    
    Returns aspects and calculated points for UI display.
    """
    try:
        return aspects_and_points_controller()
    except Exception as e:
        return jsonify_error(str(e), 500)