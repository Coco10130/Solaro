from flask import request, jsonify
from app.utils.time_utils import julian_day_from_local
from app.helpers.compatibility_helper import (
    compute_planet_positions,
    detect_synastry_aspects,
    compute_section_scores,
    compute_total_score,
    extract_highlights,
)
import traceback
import sys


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
        "zodiac_sign": data.get("zodiacSign"),
    }


def compatibility_controller():
    try:
        body = request.get_json(force=True)
        print(f"[DEBUG] Received body: {body}", file=sys.stderr)

        personA = _parse_person(body.get("personA"), "personA")
        personB = _parse_person(body.get("personB"), "personB")
        relationship_type = body.get("relationshipType", "love").lower()
        
        print(f"[DEBUG] Relationship type: {relationship_type}", file=sys.stderr)

        # Validate relationship type
        valid_types = ["love", "business", "friendship", "family"]
        if relationship_type not in valid_types:
            raise ValueError(f"Invalid relationshipType. Must be one of: {', '.join(valid_types)}")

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
        print(f"[DEBUG] Detected {len(aspects)} aspects", file=sys.stderr)

        # NEW: Pass relationship type to scoring
        section_scores = compute_section_scores(aspects, relationship_type)
        print(f"[DEBUG] Section scores: {section_scores}", file=sys.stderr)
        
        total = compute_total_score(section_scores, relationship_type)
        print(f"[DEBUG] Total score: {total}", file=sys.stderr)

        highlights = extract_highlights(aspects, top_n=3)

        return jsonify({
            "relationship_type": relationship_type,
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
                    "zodiac_sign": personA.get("zodiac_sign"),
                },
                "personB": {
                    "local_datetime": local_b.isoformat(),
                    "utc_datetime": utc_b.isoformat(),
                    "zodiac_sign": personB.get("zodiac_sign"),
                },
            },
        })

    except Exception as e:
        # Print full traceback for debugging
        print(f"[ERROR] Exception occurred: {str(e)}", file=sys.stderr)
        print(f"[ERROR] Traceback:", file=sys.stderr)
        traceback.print_exc(file=sys.stderr)
        
        return jsonify({"error": str(e)}), 400
