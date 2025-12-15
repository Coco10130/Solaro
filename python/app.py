# import os
# from flask import Flask, request, jsonify
# import swisseph as swe
# from datetime import datetime, timedelta, timezone

# # -------------------------------------------------------------------
# # App
# # -------------------------------------------------------------------
# app = Flask(__name__)

# # -------------------------------------------------------------------
# # Swiss Ephemeris setup
# # -------------------------------------------------------------------
# BASE_DIR = os.path.dirname(os.path.abspath(__file__))
# EPHE_PATH = os.path.join(BASE_DIR, "ephe")

# swe.set_ephe_path(EPHE_PATH)


# # -------------------------------------------------------------------
# # Constants
# # -------------------------------------------------------------------
# SIGNS = [
#     "Aries", "Taurus", "Gemini", "Cancer", "Leo", "Virgo",
#     "Libra", "Scorpio", "Sagittarius", "Capricorn", "Aquarius", "Pisces"
# ]

# ASPECTS = [
#     ("conjunction", 0, 8),
#     ("sextile", 60, 4),
#     ("square", 90, 6),
#     ("trine", 120, 6),
#     ("quincunx", 150, 3),
#     ("opposition", 180, 8),
# ]

# DAILY_PLANETS = {
#     "sun": swe.SUN,
#     "moon": swe.MOON,
#     "mercury": swe.MERCURY,
#     "venus": swe.VENUS,
#     "mars": swe.MARS,
#     "jupiter": swe.JUPITER,
#     "saturn": swe.SATURN,
# }

# # -------------------------------------------------------------------
# # Helpers
# # -------------------------------------------------------------------
# def norm360(x):
#     return x % 360.0

# def diff180(a, b):
#     d = abs(norm360(a) - norm360(b))
#     return 360 - d if d > 180 else d

# def sign_info(lon):
#     lon = norm360(lon)
#     sign_index = int(lon // 30)
#     return {
#         "lon": round(lon, 6),
#         "sign": SIGNS[sign_index],
#         "deg_in_sign": round(lon % 30, 6),
#     }

# def moon_phase(jd):
#     sun_lon = swe.calc_ut(jd, swe.SUN)[0][0]
#     moon_lon = swe.calc_ut(jd, swe.MOON)[0][0]
#     diff = (moon_lon - sun_lon) % 360

#     if diff < 45:
#         return "New Moon"
#     elif diff < 90:
#         return "Waxing Crescent"
#     elif diff < 135:
#         return "First Quarter"
#     elif diff < 180:
#         return "Waxing Gibbous"
#     elif diff < 225:
#         return "Full Moon"
#     elif diff < 270:
#         return "Waning Gibbous"
#     elif diff < 315:
#         return "Last Quarter"
#     else:
#         return "Waning Crescent"

# def julian_day_from_local(year, month, day, hour, minute, tz_offset):
#     tzinfo = timezone(timedelta(hours=tz_offset))
#     local_dt = datetime(year, month, day, hour, minute, 0, tzinfo=tzinfo)
#     utc_dt = local_dt.astimezone(timezone.utc)
#     ut = utc_dt.hour + utc_dt.minute / 60.0
#     jd = swe.julday(utc_dt.year, utc_dt.month, utc_dt.day, ut)
#     return jd, local_dt, utc_dt

# @app.route("/health")
# def health():
#     return {"status": "ok"}

# @app.route("/debug-ephe")
# def debug_ephe():
#     return jsonify({
#         "ephe_path": EPHE_PATH,
#         "files": os.listdir(EPHE_PATH)
#     })

# @app.route("/daily-astrology", methods=["GET"])
# def daily_astrology():
#     try:
#         year = int(request.args["year"])
#         month = int(request.args["month"])
#         day = int(request.args["day"])
#         tz_offset = float(request.args.get("tz", 0))

#         # Use noon for stability
#         jd, local_dt, utc_dt = julian_day_from_local(
#             year, month, day, 12, 0, tz_offset
#         )

#         flags = swe.FLG_SPEED

#         sun_xx, _ = swe.calc_ut(jd, swe.SUN, flags)
#         moon_xx, _ = swe.calc_ut(jd, swe.MOON, flags)

#         sun = sign_info(float(sun_xx[0]))
#         moon = sign_info(float(moon_xx[0]))

#         planets = {}
#         longs = []

#         for name, pid in DAILY_PLANETS.items():
#             xx, _ = swe.calc_ut(jd, pid, flags)
#             lon = float(xx[0])
#             planets[name] = sign_info(lon)
#             longs.append((name, lon))

#         aspects = []
#         for i in range(len(longs)):
#             p1, l1 = longs[i]
#             for j in range(i + 1, len(longs)):
#                 p2, l2 = longs[j]
#                 d = diff180(l1, l2)
#                 for asp, deg, orb in ASPECTS:
#                     if abs(d - deg) <= orb:
#                         aspects.append({
#                             "between": [p1, p2],
#                             "aspect": asp,
#                             "orb": round(abs(d - deg), 2),
#                         })
#                         break

#         return jsonify({
#             "meta": {
#                 "date": local_dt.date().isoformat(),
#                 "utc_time": utc_dt.isoformat(),
#                 "jd": jd,
#             },
#             "sun": sun,
#             "moon": moon,
#             "moon_phase": moon_phase(jd),
#             "planets": planets,
#             "aspects": aspects,
#         })

#     except Exception as e:
#         return jsonify({"error": str(e)}), 500

# # -------------------------------------------------------------------
# # BASIC CHART
# # -------------------------------------------------------------------
# @app.route("/chart-basics", methods=["GET"])
# def chart_basics():
#     try:
#         year = int(request.args["year"])
#         month = int(request.args["month"])
#         day = int(request.args["day"])
#         hour = int(request.args["hour"])
#         minute = int(request.args["minute"])
#         tz_offset = float(request.args["tz"])
#         lat = float(request.args["lat"])
#         lon = float(request.args["lon"])

#         jd, local_dt, utc_dt = julian_day_from_local(
#             year, month, day, hour, minute, tz_offset
#         )

#         cusps, ascmc = swe.houses(jd, lat, lon, b'P')

#         sun_xx, _ = swe.calc_ut(jd, swe.SUN)
#         moon_xx, _ = swe.calc_ut(jd, swe.MOON)

#         return jsonify({
#             "meta": {
#                 "local_time": local_dt.isoformat(),
#                 "utc_time": utc_dt.isoformat(),
#                 "jd": jd,
#             },
#             "sun": sign_info(float(sun_xx[0])),
#             "moon": sign_info(float(moon_xx[0])),
#             "ascendant": sign_info(float(ascmc[0])),
#         })

#     except Exception as e:
#         return jsonify({"error": str(e)}), 500

# # -------------------------------------------------------------------
# # Run
# # -------------------------------------------------------------------
# if __name__ == "__main__":
#     app.run(debug=True, use_reloader=False)


from app import create_app

app = create_app()

if __name__ == "__main__":
    app.run(debug=True)
