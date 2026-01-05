from flask import request, jsonify
from app.utils.time_utils import julian_day_from_local
from app.helpers.compatibility_helper import (
    compute_planet_positions,
    detect_synastry_aspects,
    compute_section_scores,
    compute_total_score,
    extract_highlights,
)

REQUIRED_FIELDS = {"year", "month", "day", "lat", "lon", "tz"}

def _parse_person(data, label):
    if not data:
        raise ValueError(f"Missing {label} data")

    missing = REQUIRED_FIELDS - data.keys()
    if missing:
        raise ValueError(f"{label} missing fields: {', '.join(missing)}")

    return {
        "year": int(data["year"]),
        "month": int(data["month"]),
        "day": int(data["day"]),
        "hour": int(data.get("hour", 12)),
        "minute": int(data.get("minute", 0)),
        "tz": float(data["tz"]),
        "lat": float(data["lat"]),
        "lon": float(data["lon"]),
    }


def compatibility_controller():
    try:
        body = request.get_json(force=True)

        personA = _parse_person(body.get("personA"), "personA")
        personB = _parse_person(body.get("personB"), "personB")

        jd_a, local_a, utc_a = julian_day_from_local(
            personA["year"],
            personA["month"],
            personA["day"],
            personA["hour"],
            personA["minute"],
            personA["tz"],
        )

        jd_b, local_b, utc_b = julian_day_from_local(
            personB["year"],
            personB["month"],
            personB["day"],
            personB["hour"],
            personB["minute"],
            personB["tz"],
        )

        pos_a = compute_planet_positions(jd_a)
        pos_b = compute_planet_positions(jd_b)

        aspects = detect_synastry_aspects(pos_a, pos_b)

        section_scores = compute_section_scores(aspects)
        total = compute_total_score(section_scores)

        highlights = extract_highlights(aspects, top_n=3)

        return jsonify({
            "scores": {
                "total": total,
                "love_emotional": section_scores["love_emotional"],
                "communication": section_scores["communication"],
                "chemistry": section_scores["chemistry"],
                "long_term": section_scores["long_term"],
            },
            "signals": {
                "aspects": aspects,
                "highlights": highlights,
            },
            "meta": {
                "personA": {
                    "local_datetime": local_a.isoformat(),
                    "utc_datetime": utc_a.isoformat(),
                },
                "personB": {
                    "local_datetime": local_b.isoformat(),
                    "utc_datetime": utc_b.isoformat(),
                },
            },
        })

    except Exception as e:
        return jsonify({"error": str(e)}), 400
