import os
from flask import Flask, request, jsonify
import swisseph as swe
from datetime import datetime, timedelta, timezone

app = Flask(__name__)

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
EPHE_PATH = os.path.join(BASE_DIR, "ephe") + os.sep 

os.environ["SE_EPHE_PATH"] = EPHE_PATH
swe.set_ephe_path(EPHE_PATH)

print("EPHE_PATH =", EPHE_PATH)
print("EPHE has seas_18.se1 =", os.path.exists(os.path.join(EPHE_PATH, "seas_18.se1")))

SIGNS = [
    "Aries", "Taurus", "Gemini", "Cancer", "Leo", "Virgo",
    "Libra", "Scorpio", "Sagittarius", "Capricorn", "Aquarius", "Pisces"
]

ASPECTS = [
    ("conjunction", 0, 8),
    ("sextile", 60, 4),
    ("square", 90, 6),
    ("trine", 120, 6),
    ("quincunx", 150, 3),
    ("opposition", 180, 8),
]

def norm360(x: float) -> float:
    x = x % 360.0
    return x + 360.0 if x < 0 else x

def diff180(a: float, b: float) -> float:
    d = abs(norm360(a) - norm360(b))
    return 360.0 - d if d > 180.0 else d

def sign_info(lon: float):
    lon = norm360(lon)
    sign_index = int(lon // 30)
    deg_in_sign = lon % 30
    return {
        "lon": round(lon, 6),
        "sign": SIGNS[sign_index],
        "sign_index": sign_index,
        "deg_in_sign": round(deg_in_sign, 6),
    }

def normalize_cusps(cusps):
    c = list(cusps)
    if len(c) == 12:
        return [None] + c
    if len(c) == 13:
        return c
    raise ValueError(f"Unexpected cusps length: {len(c)}")

def house_from_cusps(cusps_1to12, lon: float) -> int:
    lon = norm360(lon)
    for i in range(1, 13):
        a = norm360(cusps_1to12[i])
        b = norm360(cusps_1to12[1] if i == 12 else cusps_1to12[i + 1])

        if a <= b:
            if a <= lon < b:
                return i
        else:
            if lon >= a or lon < b:
                return i
    return 12

@app.route("/debug-ephe")
def debug_ephe():
    return jsonify({
        "EPHE_PATH": EPHE_PATH,
        "exists_seas_18": os.path.exists(os.path.join(EPHE_PATH, "seas_18.se1")),
        "sample_files": sorted(os.listdir(EPHE_PATH))[:20],
    })


@app.route("/health")
def health():
    return {"status": "ok"}

@app.route("/full-chart", methods=["GET"])
def full_chart():
    try:
        year = int(request.args["year"])
        month = int(request.args["month"])
        day = int(request.args["day"])
        hour = int(request.args["hour"])
        minute = int(request.args["minute"])
        tz_offset = float(request.args["tz"])
        lat = float(request.args["lat"])
        lon = float(request.args["lon"])

        hsys_raw = request.args.get("hsys", "P")
        hsys = hsys_raw.strip().upper()[0]
        hsys_b = hsys.encode("ascii")[0:1]   # ✅ FIX: must be 1-byte

        sidereal = request.args.get("sidereal", "0").strip() == "1"

        # local -> UTC
        tzinfo = timezone(timedelta(hours=tz_offset))
        local_dt = datetime(year, month, day, hour, minute, 0, tzinfo=tzinfo)
        utc_dt = local_dt.astimezone(timezone.utc)

        ut_decimal = utc_dt.hour + utc_dt.minute / 60.0 + utc_dt.second / 3600.0
        jd_ut = swe.julday(utc_dt.year, utc_dt.month, utc_dt.day, ut_decimal)

        flags = swe.FLG_SPEED
        if sidereal:
            swe.set_sid_mode(swe.SIDM_LAHIRI, 0, 0)
            flags |= swe.FLG_SIDEREAL

        cusps, ascmc = swe.houses(jd_ut, lat, lon, hsys_b)
        cusps = normalize_cusps(cusps)

        asc = norm360(ascmc[0])
        mc = norm360(ascmc[1])

        bodies = {
            "sun": swe.SUN,
            "moon": swe.MOON,
            "mercury": swe.MERCURY,
            "venus": swe.VENUS,
            "mars": swe.MARS,
            "jupiter": swe.JUPITER,
            "saturn": swe.SATURN,
            "uranus": swe.URANUS,
            "neptune": swe.NEPTUNE,
            "pluto": swe.PLUTO,
            "true_node": swe.TRUE_NODE,
            "chiron": swe.CHIRON,
            "lilith_mean": swe.MEAN_APOG,
        }

        chart = {
            "meta": {
                "local_time": local_dt.isoformat(),
                "utc_time": utc_dt.isoformat(),
                "jd_ut": jd_ut,
                "house_system": hsys,
                "zodiac": "sidereal" if sidereal else "tropical",
            },
            "angles": {
                "ascendant": sign_info(asc),
                "midheaven": sign_info(mc),
                "descendant": sign_info(norm360(asc + 180)),
                "imum_coeli": sign_info(norm360(mc + 180)),
            },
            "houses": {f"house_{i}": sign_info(cusps[i]) for i in range(1, 13)},
            "bodies": {},
            "aspects": [],
        }

        longs = []
        for name, pid in bodies.items():
            xx, _ = swe.calc_ut(jd_ut, pid, flags)
            lon_ecl = float(xx[0])
            lat_ecl = float(xx[1])
            spd_lon = float(xx[3])

            info = sign_info(lon_ecl)
            info.update({
                "lat": round(lat_ecl, 6),
                "speed_lon": round(spd_lon, 6),
                "retrograde": spd_lon < 0,
                "house": house_from_cusps(cusps, lon_ecl),
            })

            chart["bodies"][name] = info
            longs.append((name, info["lon"]))

        for i in range(len(longs)):
            n1, l1 = longs[i]
            for j in range(i + 1, len(longs)):
                n2, l2 = longs[j]
                d = diff180(l1, l2)
                for asp_name, asp_deg, orb in ASPECTS:
                    delta = abs(d - asp_deg)
                    if delta <= orb:
                        chart["aspects"].append({
                            "between": [n1, n2],
                            "aspect": asp_name,
                            "orb": round(delta, 6),
                            "separation": round(d, 6),
                        })
                        break

        return jsonify(chart)

    except Exception as e:
        return jsonify({"error": str(e), "type": e.__class__.__name__}), 500
    
@app.route("/chart-basics", methods=["GET"])
def chart_basics():
    try:
        year = int(request.args["year"])
        month = int(request.args["month"])
        day = int(request.args["day"])
        hour = int(request.args["hour"])
        minute = int(request.args["minute"])
        tz_offset = float(request.args["tz"])
        lat = float(request.args["lat"])
        lon = float(request.args["lon"])

        hsys_raw = request.args.get("hsys", "P")
        hsys = hsys_raw.strip().upper()[0]
        hsys_b = hsys.encode("ascii")[0:1]

        sidereal = request.args.get("sidereal", "0").strip() == "1"

        tzinfo = timezone(timedelta(hours=tz_offset))
        local_dt = datetime(year, month, day, hour, minute, 0, tzinfo=tzinfo)
        utc_dt = local_dt.astimezone(timezone.utc)

        ut_decimal = utc_dt.hour + utc_dt.minute / 60.0 + utc_dt.second / 3600.0
        jd_ut = swe.julday(utc_dt.year, utc_dt.month, utc_dt.day, ut_decimal)

        flags = swe.FLG_SPEED
        if sidereal:
            swe.set_sid_mode(swe.SIDM_LAHIRI, 0, 0)
            flags |= swe.FLG_SIDEREAL

        cusps, ascmc = swe.houses(jd_ut, lat, lon, hsys_b)
        asc_lon = float(ascmc[0])
        asc = sign_info(asc_lon)

        sun_xx, _ = swe.calc_ut(jd_ut, swe.SUN, flags)
        sun = sign_info(float(sun_xx[0]))

        moon_xx, _ = swe.calc_ut(jd_ut, swe.MOON, flags)
        moon = sign_info(float(moon_xx[0]))

        return jsonify({
            "meta": {
                "local_time": local_dt.isoformat(),
                "utc_time": utc_dt.isoformat(),
                "jd_ut": jd_ut,
                "house_system": hsys,
                "zodiac": "sidereal" if sidereal else "tropical",
            },

            "sun_sign": sun["sign"],
            "moon_sign": moon["sign"],
            "ascendant_sign": asc["sign"],

            "sun_lon": sun["lon"],
            "moon_lon": moon["lon"],
            "ascendant_lon": asc["lon"],

            # extra (optional display)
            "sun": sun,
            "moon": moon,
            "ascendant": asc,
        })

    except Exception as e:
        return jsonify({"error": str(e), "type": e.__class__.__name__}), 500


if __name__ == "__main__":
    app.run(debug=True, use_reloader=False)

