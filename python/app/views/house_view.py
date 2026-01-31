from flask import jsonify


def jsonify_houses(meta, houses, ascendant, midheaven, house_placements):
    """
    Format house data for JSON response.
    
    Args:
        meta: Metadata (date, time, location)
        houses: List of house data with cusps and signs
        ascendant: Ascendant (Rising sign) info
        midheaven: Midheaven (MC) info
        house_placements: Planets in each house
    
    Returns:
        Flask JSON response
    """
    return jsonify({
        "meta": meta,
        "angles": {
            "ascendant": ascendant,
            "midheaven": midheaven
        },
        "houses": houses,
        "placements": house_placements
    })