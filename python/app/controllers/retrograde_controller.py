from flask import request, jsonify
import swisseph as swe
from datetime import datetime, timedelta, timezone
from app.models.astrology_model import get_active_retrogrades


def retrograde_controller():
    tz_offset = float(request.args.get("tz", 0))  # default to UTC if missing

    tzinfo = timezone(timedelta(hours=tz_offset))
    now_local = datetime.now(tzinfo)
    now_utc = now_local.astimezone(timezone.utc)

    jd = swe.julday(
        now_utc.year,
        now_utc.month,
        now_utc.day,
        now_utc.hour + now_utc.minute / 60.0,
    )

    retrogrades = get_active_retrogrades(jd)

    return jsonify({
        "date": now_local.strftime("%Y-%m-%d"),
        "active_retrogrades": retrogrades,  # already a list, can be []
    })