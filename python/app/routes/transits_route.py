from flask import Blueprint
from app.controllers.transits_controller import transits_controller
from app.views.astrology_view import jsonify_error

transits_bp = Blueprint("transits", __name__)

@transits_bp.route("/transits", methods=["GET"])
def get_transits():
    try:
        return transits_controller()
    except Exception as e:
        return jsonify_error(str(e), 500)