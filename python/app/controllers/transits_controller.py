from flask import request
from datetime import datetime, timedelta
import swisseph as swe

from app.models.astrology_model import (
    calculate_all_planets_with_outer,
    calculate_transits,
)
from app.utils.time_utils import julian_day_from_local
from app.views.astrology_view import jsonify_transits


ASPECT_TYPES = {
    "conjunction": "neutral",
    "sextile": "harmonious",
    "square": "tension",
    "trine": "harmonious",
    "quincunx": "neutral",
    "opposition": "tension",
}

ASPECT_CONTENT = {
    "conjunction": {
        "theme": "Focused energy",
        "meaning": "This transit brings the two planetary themes into one strong focus.",
        "guidance": "Notice what feels louder than usual and choose one grounded action.",
        "watch_out_for": "Avoid reacting too quickly just because the energy feels urgent.",
        "best_use": "Set an intention, begin something simple, or name what needs attention.",
    },
    "sextile": {
        "theme": "Supportive opportunity",
        "meaning": "This transit opens a gentle opportunity for growth, ease, and cooperation.",
        "guidance": "Use the opening while it is available; small choices can move smoothly today.",
        "watch_out_for": "Do not ignore the opportunity just because it feels subtle.",
        "best_use": "Reflect, connect, create, or take a low-pressure step forward.",
    },
    "square": {
        "theme": "Inner tension",
        "meaning": "This transit can create friction that reveals where adjustment is needed.",
        "guidance": "Slow down before responding and turn the pressure into a practical next step.",
        "watch_out_for": "Be mindful of defensiveness, impatience, or forcing an outcome.",
        "best_use": "Problem-solving, honest reflection, boundaries, and disciplined action.",
    },
    "trine": {
        "theme": "Natural flow",
        "meaning": "This transit supports ease, confidence, and a more natural expression of energy.",
        "guidance": "Let momentum help you, but still choose where you want that energy to go.",
        "watch_out_for": "Comfort can become passivity if you do not engage with it.",
        "best_use": "Creative work, emotional ease, learning, restoration, and supportive talks.",
    },
    "quincunx": {
        "theme": "Subtle adjustment",
        "meaning": "This transit points to an uncomfortable mismatch that needs gentle recalibration.",
        "guidance": "Make small adjustments instead of trying to solve everything at once.",
        "watch_out_for": "Avoid overcorrecting or blaming yourself for unclear feelings.",
        "best_use": "Habit tuning, self-awareness, compromise, and quiet course correction.",
    },
    "opposition": {
        "theme": "Awareness through contrast",
        "meaning": "This transit can show tension between two needs, people, or parts of your life.",
        "guidance": "Look for balance before choosing sides; the lesson may be in the mirror.",
        "watch_out_for": "Watch for projection, all-or-nothing thinking, or emotional tug-of-war.",
        "best_use": "Relationship insight, perspective-taking, negotiation, and balance.",
    },
}

PLANET_THEMES = {
    "sun": "identity and confidence",
    "moon": "emotions and intuition",
    "mercury": "thoughts and communication",
    "venus": "love, values, and attraction",
    "mars": "action, desire, and courage",
    "jupiter": "growth, faith, and opportunity",
    "saturn": "discipline, limits, and responsibility",
    "uranus": "change, freedom, and awakening",
    "neptune": "dreams, sensitivity, and spirituality",
    "pluto": "power, depth, and transformation",
}


def transits_controller():
    """
    Calculate current transits to user's natal chart.

    Required params:
    - natal_year, natal_month, natal_day, natal_hour, natal_minute
    - natal_tz, lat, lon

    Optional params:
    - transit_year, transit_month, transit_day (defaults to today)
    - limit (default: 5)
    """
    from app.config import EPHE_PATH
    swe.set_ephe_path(EPHE_PATH)

    natal_year = int(request.args["year"])
    natal_month = int(request.args["month"])
    natal_day = int(request.args["day"])
    natal_hour = int(request.args["hour"])
    natal_minute = int(request.args["minute"])
    natal_tz = float(request.args["tz"])

    natal_jd, _, _ = julian_day_from_local(
        natal_year, natal_month, natal_day,
        natal_hour, natal_minute, natal_tz
    )
    _, natal_longs = calculate_all_planets_with_outer(natal_jd)

    server_now = datetime.now()
    transit_year = int(request.args.get("transit_year", server_now.year))
    transit_month = int(request.args.get("transit_month", server_now.month))
    transit_day = int(request.args.get("transit_day", server_now.day))
    transit_hour = int(request.args.get("transit_hour", 12))
    transit_minute = int(request.args.get("transit_minute", 0))
    transit_tz = float(request.args.get("transit_tz", natal_tz))
    transit_now = datetime.utcnow() + timedelta(hours=transit_tz)
    limit = int(request.args.get("limit", 5))

    transit_jd, transit_dt, _ = julian_day_from_local(
        transit_year, transit_month, transit_day,
        transit_hour, transit_minute, transit_tz
    )
    _, transit_longs = calculate_all_planets_with_outer(transit_jd)

    all_transits = calculate_transits(natal_longs, transit_longs, limit)
    formatted_transits = [
        format_transit_card(transit, transit_dt, transit_now)
        for transit in all_transits
    ]

    return jsonify_transits(transits=formatted_transits)


def format_orb(orb):
    degrees = int(orb)
    minutes = int((orb - degrees) * 60)
    return f"{degrees} deg {minutes:02d}'"


def format_transit_description(transit_planet, aspect, natal_planet):
    t = format_label(transit_planet)
    a = format_label(aspect)
    n = format_label(natal_planet)
    return f"Transit {t} {a} Natal {n}"


def format_label(value):
    return value.replace("_", " ").title()


def get_influence_level(orb):
    if orb <= 1:
        return "Intense"
    if orb <= 2.5:
        return "Strong"
    if orb <= 4:
        return "Moderate"
    return "Light"


def get_timing_label(transit_dt, now):
    if transit_dt.date() == now.date():
        return "Active today"
    return f"Active on {transit_dt.date().isoformat()}"


def format_transit_card(transit, transit_dt, now):
    transit_planet = transit["transit_planet"]
    natal_planet = transit["natal_planet"]
    aspect = transit["aspect"]
    orb = transit["orb"]
    aspect_content = ASPECT_CONTENT.get(aspect, ASPECT_CONTENT["conjunction"])
    transit_theme = PLANET_THEMES.get(transit_planet, "current energy")
    natal_theme = PLANET_THEMES.get(natal_planet, "your birth chart pattern")

    return {
        "id": f"{transit_planet}-{aspect}-{natal_planet}",
        "title": format_transit_description(transit_planet, aspect, natal_planet),
        "category": ASPECT_TYPES.get(aspect, "neutral"),
        "theme": aspect_content["theme"],
        "meaning": (
            f"{aspect_content['meaning']} It connects today's {transit_theme} "
            f"with your natal {natal_theme}."
        ),
        "guidance": aspect_content["guidance"],
        "watch_out_for": aspect_content["watch_out_for"],
        "best_use": aspect_content["best_use"],
        "timing": {
            "label": get_timing_label(transit_dt, now),
            "date": transit_dt.date().isoformat(),
            "time": transit_dt.isoformat(),
            "is_today": transit_dt.date() == now.date(),
        },
        "intensity": {
            "level": get_influence_level(orb),
            "orb": orb,
            "orb_display": format_orb(orb),
        },
        "astrology_details": {
            "transit_planet": format_label(transit_planet),
            "natal_planet": format_label(natal_planet),
            "aspect": format_label(aspect),
        },
    }
