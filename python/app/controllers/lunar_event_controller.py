from flask import request, jsonify
from app.utils.time_utils import julian_day_from_local
from app.helpers.lunar_event_helper import get_lunar_info, next_lunar_event


def lunar_info_controller():
    """
    GET /api/lunar/info
    
    Query params:
        year, month, day (required)
        hour, minute (optional, default 12:00)
        tz (optional, timezone offset, default 0)
    
    Returns complete lunar information for the given date.
    """
    try:
        year = int(request.args["year"])
        month = int(request.args["month"])
        day = int(request.args["day"])

        hour = int(request.args.get("hour", 12))
        minute = int(request.args.get("minute", 0))
        tz = float(request.args.get("tz", 0))

        jd, local_dt, utc_dt = julian_day_from_local(
            year, month, day, hour, minute, tz
        )

        lunar = get_lunar_info(utc_dt)

        return jsonify({
            "date": local_dt.strftime("%Y-%m-%d"),
            "timezone_offset": tz,
            "lunar_day": lunar["lunar_day"],
            "moon_sign": lunar["moon_sign"],
            "moon_position": lunar["moon_position"],
            "current_phase": lunar["current_phase"],
            "previous_event": {
                "name": lunar["previous_event"]["name"],
                "datetime_utc": lunar["previous_event"]["datetime_utc"].isoformat(),
                "days_ago": lunar["previous_event"]["days_ago"],
            } if lunar["previous_event"] else None,
            "next_event": {
                "name": lunar["next_event"]["name"],
                "datetime_utc": lunar["next_event"]["datetime_utc"].isoformat(),
                "days_until": lunar["next_event"]["days_until"],
                "moon_sign": lunar["next_event"]["moon_sign"],
            } if lunar["next_event"] else None,
        })

    except KeyError as e:
        return jsonify({
            "error": "Missing required parameter",
            "detail": str(e)
        }), 400
    except Exception as e:
        return jsonify({
            "error": "Failed to compute lunar info",
            "detail": str(e)
        }), 500


def lunar_event_controller():

    try:
        year = int(request.args["year"])
        month = int(request.args["month"])
        day = int(request.args["day"])

        hour = int(request.args.get("hour", 12))
        minute = int(request.args.get("minute", 0))
        tz = float(request.args.get("tz", 0))
        phase = request.args.get("phase", "Full Moon")

        jd, local_dt, utc_dt = julian_day_from_local(
            year, month, day, hour, minute, tz
        )

        event = next_lunar_event(phase, utc_dt)

        return jsonify({
            "base_date": local_dt.strftime("%Y-%m-%d"),
            "timezone_offset": tz,
            "next_lunar_event": {
                "name": event["event"],
                "datetime_utc": event["datetime_utc"].isoformat(),
                "days_until": event["days_until"],
                "moon_sign": event["moon_sign"],
            }
        })

    except KeyError as e:
        return jsonify({
            "error": "Missing required parameter",
            "detail": str(e)
        }), 400
    except ValueError as e:
        return jsonify({
            "error": "Invalid parameter value",
            "detail": str(e)
        }), 400
    except Exception as e:
        return jsonify({
            "error": "Failed to compute lunar event",
            "detail": str(e)
        }), 500