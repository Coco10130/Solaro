from flask import Flask, request, jsonify
import os
from dotenv import load_dotenv

# Load environment variables FIRST
load_dotenv()

# Import config to set ephemeris path BEFORE any calculations
from app import config  # Import as 'config' module
from app.middlewares.rate_limiter import register_rate_limiter

def create_app():
    app = Flask(__name__)
    register_rate_limiter(app)

    # Verify the path is set (already done in config.py)
    import swisseph as swe
    print("=" * 70)
    print("✅ Swiss Ephemeris Configuration (from config.py)")
    print(f"   Path: {config.EPHE_PATH}")  # Use config.EPHE_PATH, not app.config
    print(f"   Path exists: {os.path.exists(config.EPHE_PATH)}")
    print("=" * 70)

    # --------------------------------------------------
    # Check API key (Global)
    # --------------------------------------------------
    @app.before_request
    def check_api_key():
        public_endpoints = ["health.root_check", "health.health_check"]

        if request.endpoint in public_endpoints:
            return None
        
        api_key = request.headers.get("X-API-Key")
        valid_api_key = os.getenv("API_KEY")

        if not api_key:
            return jsonify({"error": "API key is missing"}), 401
        
        if api_key != valid_api_key:
            return jsonify({"error": "Invalid API key"}), 403

    # --------------------------------------------------
    # Register Blueprints
    # --------------------------------------------------
    from app.routes.health_routes import health_bp
    from app.routes.daily_routes import daily_bp
    from app.routes.chart_routes import chart_bp
    from app.routes.energy_routes import energy_bp
    from app.routes.cosmic_signal_routes import cosmic_signal_bp
    from app.routes.planet_positions_routes import planet_positions_bp
    from app.routes.elemental_routes import elemental_bp
    from app.routes.daily_guidance_route import daily_guidance_bp
    from app.routes.lunar_event_route import lunar_event_bp
    from app.routes.compatibility_route import compatibility_calculation_bp
    from app.routes.house_routes import house_bp
    from app.routes.retrograde_route import retrograde_bp
    from app.routes.aspects_points_route import aspects_points_bp
    from app.routes.transits_route import transits_bp
    from app.routes.chart_planets_route import chart_planets_bp

    app.register_blueprint(health_bp)
    app.register_blueprint(daily_bp)
    app.register_blueprint(chart_bp)
    app.register_blueprint(energy_bp)
    app.register_blueprint(cosmic_signal_bp)
    app.register_blueprint(planet_positions_bp)
    app.register_blueprint(elemental_bp)
    app.register_blueprint(daily_guidance_bp)
    app.register_blueprint(lunar_event_bp)
    app.register_blueprint(compatibility_calculation_bp)
    app.register_blueprint(house_bp)
    app.register_blueprint(retrograde_bp)
    app.register_blueprint(aspects_points_bp)
    app.register_blueprint(transits_bp)
    app.register_blueprint(chart_planets_bp)

    return app
