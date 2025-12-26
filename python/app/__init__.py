from flask import Flask
import os
import swisseph as swe
from dotenv import load_dotenv

load_dotenv()

def create_app():
    app = Flask(__name__)

    # --------------------------------------------------
    # Swiss Ephemeris setup (ABSOLUTE PATH – Windows-safe)
    # --------------------------------------------------
    BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    EPHE_PATH = os.getenv("EPHE_PATH", os.path.join(BASE_DIR, "ephe"))
    EPHE_PATH = os.path.abspath(EPHE_PATH)

    swe.set_ephe_path(EPHE_PATH)

    print("✅ Swiss Ephemeris path set to:", EPHE_PATH)

    # --------------------------------------------------
    # Register Blueprints
    # --------------------------------------------------
    from app.routes.health_routes import health_bp
    from app.routes.daily_routes import daily_bp
    from app.routes.chart_routes import chart_bp
    from app.routes.energy_routes import energy_bp
    from app.routes.cosmic_signal_routes import cosmic_signal_bp
    from app.routes.planetary_hours_routes import planetary_hours_bp
    from app.routes.elemental_routes import elemental_bp
    from app.routes.daily_guidance_route import daily_guidance_bp
    from app.routes.lunar_event_route import lunar_event_bp
    from app.routes.compatibility_route import compatibility_calculation_bp

    app.register_blueprint(health_bp)
    app.register_blueprint(daily_bp)
    app.register_blueprint(chart_bp)
    app.register_blueprint(energy_bp)
    app.register_blueprint(cosmic_signal_bp)
    app.register_blueprint(planetary_hours_bp)
    app.register_blueprint(elemental_bp)
    app.register_blueprint(daily_guidance_bp)
    app.register_blueprint(lunar_event_bp)
    app.register_blueprint(compatibility_calculation_bp)

    return app
