from flask import request, jsonify
import swisseph as swe
from app.constants import (
    SIGNS,
    ASPECTS,
    DAILY_PLANETS,
    DAY_RULERS
)
from app.utils.time_utils import julian_day_from_local
from app.helpers.moon_phase_helper import classify_moon_phase

def daily_guidance_controller():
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

        positions = {}
        for name, planet in DAILY_PLANETS.items():
            lon_lat, _ = swe.calc_ut(jd, planet)
            longitude = lon_lat[0]

            sign_index = int(longitude // 30)
            sign = SIGNS[sign_index]

            positions[name] = {
                "longitude": round(longitude, 2),
                "sign": sign,
                "retrograde": lon_lat[3] < 0
            }

        moon_lon = positions["moon"]["longitude"]
        sun_lon = positions["sun"]["longitude"]
        moon_phase_angle = (moon_lon - sun_lon) % 360
        moon_phase = classify_moon_phase(moon_phase_angle)

        aspects = []
        planet_names = list(positions.keys())

        for i in range(len(planet_names)):
            for j in range(i + 1, len(planet_names)):
                p1 = planet_names[i]
                p2 = planet_names[j]

                diff = abs(
                    positions[p1]["longitude"] -
                    positions[p2]["longitude"]
                ) % 360

                if diff > 180:
                    diff = 360 - diff

                for aspect_name, exact_angle, orb in ASPECTS:
                    if abs(diff - exact_angle) <= orb:
                        aspects.append({
                            "from": p1,
                            "to": p2,
                            "type": aspect_name,
                            "orb": round(abs(diff - exact_angle), 2)
                        })

        # 🪐 Planetary day ruler
        weekday = local_dt.weekday()
        planetary_day = DAY_RULERS.get(weekday)

        return jsonify({
            "date": local_dt.strftime("%Y-%m-%d"),
            "weekday": local_dt.strftime("%A"),
            "planetary_day": planetary_day,
            "moon_phase": moon_phase,
            "positions": positions,
            "aspects": aspects
        })

    except Exception as e:
        return jsonify({"error": str(e)}), 400

