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

def jsonify_chart(meta, sun, moon, ascendant):
    return jsonify({
        "meta": meta,
        "sun": sun,
        "moon": moon,
        "ascendant": ascendant,
    })
