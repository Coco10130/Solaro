from flask import jsonify

def jsonify_daily(meta, sun, moon, moon_phase_name, planets, aspects):
    return jsonify({
        "meta": meta,
        "sun": sun,
        "moon": moon,
        "moon_phase": moon_phase_name,
        "planets": planets,
        "aspects": aspects
    })


def jsonify_chart(meta, sun, moon, ascendant, natal_summary=None):
    payload = {
        "meta": meta,
        "sun": sun,
        "moon": moon,
        "ascendant": ascendant,
    }

    if natal_summary:
        payload["natal_summary"] = natal_summary

    return jsonify(payload)


def jsonify_weekly_energy(sun_sign, birth_date, weekly_forecast):
    return jsonify({
        "sun_sign": sun_sign,
        "birth_date": birth_date,
        "weekly_forecast": weekly_forecast
    })


def jsonify_elemental_balance(meta, sun_sign, moon_sign, ascendant, dominant_element, tags, insight, elements, planet_positions):
    return jsonify({
        "meta": meta,
        "sun_sign": sun_sign,
        "moon_sign": moon_sign,
        "ascendant": ascendant,
        "dominant_element": dominant_element,
        "tags": tags,
        "insight": insight,
        "elements": elements,
        "planet_positions": planet_positions
    })


def jsonify_planetary_hours(meta, day_ruler, current_hour, upcoming_hours, all_hours):
    return jsonify({
        "meta": meta,
        "day_ruler": day_ruler,
        "current_planetary_hour": current_hour,
        "upcoming_hours": upcoming_hours,
        "all_hours": all_hours
    })



def jsonify_planet_positions(meta, positions):
    return jsonify({
        "meta": meta,
        "positions": positions,
    })


def jsonify_error(message, code=500):
    return jsonify({"error": message}), code


def jsonify_daily(meta, sun, moon, moon_phase_name, planets, aspects):
    return jsonify({
        "meta": meta,
        "sun": sun,
        "moon": moon,
        "moon_phase": moon_phase_name,
        "planets": planets,
        "aspects": aspects
    })


def jsonify_chart(meta, sun, moon, ascendant, natal_summary=None):
    payload = {
        "meta": meta,
        "sun": sun,
        "moon": moon,
        "ascendant": ascendant,
    }

    if natal_summary:
        payload["natal_summary"] = natal_summary

    return jsonify(payload)


def jsonify_weekly_energy(sun_sign, birth_date, weekly_forecast):
    return jsonify({
        "sun_sign": sun_sign,
        "birth_date": birth_date,
        "weekly_forecast": weekly_forecast
    })


def jsonify_elemental_balance(meta, sun_sign, moon_sign, ascendant, dominant_element, tags, insight, elements, planet_positions):
    return jsonify({
        "meta": meta,
        "sun_sign": sun_sign,
        "moon_sign": moon_sign,
        "ascendant": ascendant,
        "dominant_element": dominant_element,
        "tags": tags,
        "insight": insight,
        "elements": elements,
        "planet_positions": planet_positions
    })


def jsonify_planetary_hours(meta, day_ruler, current_hour, upcoming_hours, all_hours):
    return jsonify({
        "meta": meta,
        "day_ruler": day_ruler,
        "current_planetary_hour": current_hour,
        "upcoming_hours": upcoming_hours,
        "all_hours": all_hours
    })


def jsonify_error(message, code=500):
    return jsonify({"error": message}), code



def jsonify_natal_chart(meta, sun, moon, ascendant, natal_summary, planets, aspects, houses, elements, calculated_points=None):
    """
    Format natal chart response.
    
    Args:
        calculated_points: Optional dict of calculated points (nodes, POF, chiron)
    """
    payload = {
        "meta": meta,
        "natal_summary": natal_summary,
        "big_three": {
            "sun": sun,
            "moon": moon,
            "ascendant": ascendant,
        },
        "planets": planets,
        "aspects": aspects,
        "houses": houses,
        "elements": elements,
    }
    
    # Add calculated points if provided
    if calculated_points:
        payload["calculated_points"] = calculated_points
    
    return jsonify(payload)


def jsonify_aspects_and_points(meta, aspects, calculated_points):
    return jsonify({
        "meta": meta,
        "aspects": aspects,
        "calculated_points": calculated_points
    })

def jsonify_transits(meta, transits):
    """Format transits response."""
    return jsonify({
        "meta": meta,
        "transits": transits
    })

def jsonify_natal_positions(meta, positions, house_cusps):
    """Format full natal chart positions for the frontend."""
    return jsonify({
        "meta":        meta,
        "positions":   positions,
        "house_cusps": house_cusps,
    })

def jsonify_natal_planet(meta, position):
    """Single planet response — only what the frontend needs."""
    return jsonify({
        "meta":     meta,
        "position": position,
    })