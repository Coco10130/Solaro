from flask import Blueprint
from app.controllers.health_controller import health_controller

health_bp = Blueprint("health", __name__)

@health_bp.route("/", endpoint="root_check")
def root():
    return health_controller()

@health_bp.route("/health", endpoint="health_check")
def health():
    return health_controller()
