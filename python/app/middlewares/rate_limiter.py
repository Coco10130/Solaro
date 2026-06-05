import os
import time
from threading import Lock

from flask import jsonify, request


def _parse_positive_int(value, default):
    try:
        parsed_value = int(value)
    except (TypeError, ValueError):
        return default

    if parsed_value <= 0:
        return default

    return parsed_value


WINDOW_SECONDS = _parse_positive_int(os.getenv("RATE_LIMIT_WINDOW_SECONDS"), 15 * 60)
MAX_REQUESTS = _parse_positive_int(os.getenv("RATE_LIMIT_MAX_REQUESTS"), 100)

_clients = {}
_lock = Lock()


def register_rate_limiter(app):
    @app.before_request
    def rate_limit_request():
        if request.method == "OPTIONS":
            return None

        client_ip = request.remote_addr or "unknown"
        now = time.monotonic()

        with _lock:
            client_rate = _clients.get(client_ip)

            if not client_rate or now - client_rate["window_start"] >= WINDOW_SECONDS:
                _clients[client_ip] = {
                    "window_start": now,
                    "request_count": 1,
                }
                return None

            client_rate["request_count"] += 1

            if client_rate["request_count"] <= MAX_REQUESTS:
                return None

            retry_after = WINDOW_SECONDS - int(now - client_rate["window_start"])

        response = jsonify(
            {
                "success": False,
                "message": "Too many requests. Please try again later.",
            }
        )
        response.status_code = 429
        response.headers["Retry-After"] = str(max(retry_after, 1))
        return response
