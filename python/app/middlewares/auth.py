from flask import request, jsonify
from functools import wraps
import os


def require_api_key(f):
    @wraps(f)
    def decorated(*args, **kwargs):
        api_key = request.headers.get("X-API-Key")
        valid_api_key = os.getenv("API_KEY")

        if not api_key:
            return jsonify({"error": "API ket is missing"}), 401
        
        if api_key != valid_api_key:
            return jsonify({"error": "Invalid API key"}), 403
        
        return f(*args, **kwargs)
    return decorated