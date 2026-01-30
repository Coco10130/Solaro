# app/helpers/compatibility_helper.py

import swisseph as swe
from app.constants import (
    COMPAT_PLANETS,
    COMPAT_ASPECTS,
    ASPECT_HARMONY_WEIGHT,
    RELATIONSHIP_SECTION_RULES,
    RELATIONSHIP_WEIGHTS,
)


def angle_diff(a, b):
    diff = abs(a - b) % 360
    return diff if diff <= 180 else 360 - diff


def compute_planet_positions(jd):
    positions = {}
    for name, planet in COMPAT_PLANETS.items():
        lon_lat, _ = swe.calc_ut(jd, planet)
        lon = lon_lat[0] % 360
        positions[name] = {
            "longitude": round(lon, 4),
            "retrograde": lon_lat[3] < 0,
        }
    return positions


def detect_synastry_aspects(pos_a, pos_b):
    aspects = []

    for p1, d1 in pos_a.items():
        for p2, d2 in pos_b.items():
            diff = angle_diff(d1["longitude"], d2["longitude"])
            for aspect_name, exact_angle, orb in COMPAT_ASPECTS:
                if abs(diff - exact_angle) <= orb:
                    aspects.append({
                        "from_person": "A",
                        "to_person": "B",
                        "from": p1,
                        "to": p2,
                        "type": aspect_name,
                        "exact_angle": exact_angle,
                        "orb": round(abs(diff - exact_angle), 2),
                        "weight": ASPECT_HARMONY_WEIGHT.get(aspect_name, 0.0),
                    })

    return aspects


def _pair_key(p1, p2):
    return (p1, p2)


def score_section(aspects, rules_map):
    score = 0.0
    max_score = 0.0

    for asp in aspects:
        p1 = asp["from"]
        p2 = asp["to"]
        k = _pair_key(p1, p2)
        rk = _pair_key(p2, p1)

        if k in rules_map or rk in rules_map:
            pair_weight = rules_map.get(k, rules_map.get(rk))
            score += pair_weight * asp["weight"]
            max_score += abs(pair_weight)

    if max_score == 0:
        return 50  # Default score when no relevant aspects

    normalized = (score / max_score + 1.0) / 2.0
    return int(max(0, min(100, round(normalized * 100))))


def compute_section_scores(aspects, relationship_type="love"):
    """Compute section scores based on relationship type."""
    # Get relationship-specific rules or fall back to love
    rules_set = RELATIONSHIP_SECTION_RULES.get(
        relationship_type, 
        RELATIONSHIP_SECTION_RULES["love"]
    )
    
    sections = {}
    default_sections = ["love_emotional", "communication", "chemistry", "long_term"]
    
    for section_name in default_sections:
        # Use relationship-specific rules if available
        if section_name in rules_set:
            sections[section_name] = score_section(aspects, rules_set[section_name])
        # Fall back to love rules if section missing
        elif section_name in RELATIONSHIP_SECTION_RULES["love"]:
            sections[section_name] = score_section(
                aspects, 
                RELATIONSHIP_SECTION_RULES["love"][section_name]
            )
        # Default score if no rules found
        else:
            sections[section_name] = 50
    
    return sections


def compute_total_score(section_scores, relationship_type="love"):
    """
    Compute total score with relationship-specific weights.
    
    Args:
        section_scores: Dict of section scores
        relationship_type: Type of relationship (love, business, friendship, family)
    
    Returns:
        Total compatibility score (0-100)
    """
    weights = RELATIONSHIP_WEIGHTS.get(
        relationship_type, 
        RELATIONSHIP_WEIGHTS["love"]
    )
    
    total = 0.0
    for section, weight in weights.items():
        total += section_scores.get(section, 50) * weight
    
    return int(round(total))


def extract_highlights(aspects, top_n=3):
    """
    Extract top positive and negative aspects.
    
    Args:
        aspects: List of detected aspects
        top_n: Number of highlights to extract
    
    Returns:
        Dict with strengths and challenges
    """
    def rank_score(a):
        orb_bonus = max(0.0, 1.0 - (a["orb"] / 8.0))
        return (abs(a["weight"]) * 10.0) + orb_bonus

    positives = sorted(
        [a for a in aspects if a["weight"] > 0], 
        key=rank_score, 
        reverse=True
    )
    
    negatives = sorted(
        [a for a in aspects if a["weight"] < 0], 
        key=rank_score,
        reverse=True
    )

    return {
        "strengths": positives[:top_n],
        "challenges": negatives[:top_n],
    }