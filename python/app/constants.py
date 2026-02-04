import swisseph as swe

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

DAILY_PLANETS = {
    "sun": swe.SUN,
    "moon": swe.MOON,
    "mercury": swe.MERCURY,
    "venus": swe.VENUS,
    "mars": swe.MARS,
    "jupiter": swe.JUPITER,
    "saturn": swe.SATURN,
}

ALL_PLANETS = {
    "Sun": swe.SUN,
    "Moon": swe.MOON,
    "Mercury": swe.MERCURY,
    "Venus": swe.VENUS,
    "Mars": swe.MARS,
    "Jupiter": swe.JUPITER,
    "Saturn": swe.SATURN,
    "Uranus": swe.URANUS,
    "Neptune": swe.NEPTUNE,
    "Pluto": swe.PLUTO
}

PLANET_WEIGHTS = {
    "Sun": 3, "Moon": 3, "Mercury": 2, "Venus": 2, "Mars": 2,
    "Jupiter": 1, "Saturn": 1, "Uranus": 1, "Neptune": 1, "Pluto": 1
}

SIGN_ELEMENTS = {
    "Aries": "Fire", "Taurus": "Earth", "Gemini": "Air", "Cancer": "Water",
    "Leo": "Fire", "Virgo": "Earth", "Libra": "Air", "Scorpio": "Water",
    "Sagittarius": "Fire", "Capricorn": "Earth", "Aquarius": "Air", "Pisces": "Water"
}

ELEMENT_COLORS = {
    "Fire": "#FF6B6B",
    "Earth": "#4CAF50",
    "Air": "#4A90D9",
    "Water": "#6366F1"
}

ELEMENT_TRAITS = {
    "Fire": ["Passion", "Energy", "Leadership", "Creativity"],
    "Earth": ["Stability", "Practicality", "Patience", "Reliability"],
    "Air": ["Communication", "Intellect", "Adaptability", "Curiosity"],
    "Water": ["Intuition", "Emotion", "Empathy", "Sensitivity"]
}

PLANET_SEQUENCE = ["Saturn", "Jupiter", "Mars", "Sun", "Venus", "Mercury", "Moon"]

DAY_RULERS = {
    0: "Moon", 1: "Mars", 2: "Mercury", 3: "Jupiter",
    4: "Venus", 5: "Saturn", 6: "Sun"
}

PLANET_INFO = {
    "Sun": {"icon": "S", "color": "#FFD700", "base_energy": 90},
    "Moon": {"icon": "M", "color": "#4A90D9", "base_energy": 78},
    "Mars": {"icon": "M", "color": "#FF6B6B", "base_energy": 88},
    "Mercury": {"icon": "M", "color": "#FFA500", "base_energy": 85},
    "Jupiter": {"icon": "J", "color": "#9B59B6", "base_energy": 92},
    "Venus": {"icon": "V", "color": "#FF69B4", "base_energy": 95},
    "Saturn": {"icon": "S", "color": "#708090", "base_energy": 60}
}

SIGN_QUALITIES = {
    "Aries": "Cardinal",
    "Cancer": "Cardinal",
    "Libra": "Cardinal",
    "Capricorn": "Cardinal",
    "Taurus": "Fixed",
    "Leo": "Fixed",
    "Scorpio": "Fixed",
    "Aquarius": "Fixed",
    "Gemini": "Mutable",
    "Virgo": "Mutable",
    "Sagittarius": "Mutable",
    "Pisces": "Mutable",
}

SIGN_RULERS = {
    "Aries": "Mars",
    "Taurus": "Venus",
    "Gemini": "Mercury",
    "Cancer": "Moon",
    "Leo": "Sun",
    "Virgo": "Mercury",
    "Libra": "Venus",
    "Scorpio": "Pluto",
    "Sagittarius": "Jupiter",
    "Capricorn": "Saturn",
    "Aquarius": "Uranus",
    "Pisces": "Neptune",
}


COMPAT_PLANETS = {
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
}

COMPAT_ASPECTS = [
    ("conjunction", 0, 8),
    ("sextile", 60, 4),
    ("square", 90, 6),
    ("trine", 120, 6),
    ("opposition", 180, 8),
]

ASPECT_HARMONY_WEIGHT = {
    "conjunction": 1.0,
    "sextile": 0.8,
    "trine": 1.0,
    "square": -0.8,
    "opposition": -1.0,
}

SECTION_RULES = {
    "love_emotional": {
        ("moon", "moon"): 3.0,
        ("moon", "sun"): 2.0,
        ("venus", "moon"): 2.5,
        ("venus", "sun"): 1.5,
    },
    "communication": {
        ("mercury", "mercury"): 3.0,
        ("mercury", "moon"): 1.5,
        ("mercury", "sun"): 1.2,
    },
    "chemistry": {
        ("venus", "mars"): 4.0,
        ("mars", "moon"): 2.0,
        ("venus", "moon"): 1.5,
    },
    "long_term": {
        ("saturn", "sun"): 2.5,
        ("saturn", "moon"): 2.0,
        ("saturn", "venus"): 1.6,
        ("saturn", "mars"): 1.6,
        ("jupiter", "sun"): 1.2,
        ("jupiter", "moon"): 1.2,
    },
}

TOTAL_SECTION_WEIGHTS = {
    "love_emotional": 0.30,
    "communication": 0.20,
    "chemistry": 0.25,
    "long_term": 0.25,
}

RELATIONSHIP_WEIGHTS = {
    "love": {
        "love_emotional": 0.35,
        "communication": 0.25,
        "chemistry": 0.25,
        "long_term": 0.15,
    },
    "business": {
        "love_emotional": 0.10,
        "communication": 0.35,
        "chemistry": 0.10,
        "long_term": 0.45,
    },
    "friendship": {
        "love_emotional": 0.20,
        "communication": 0.40,
        "chemistry": 0.15,
        "long_term": 0.25,
    },
    "family": {
        "love_emotional": 0.30,
        "communication": 0.30,
        "chemistry": 0.05,
        "long_term": 0.35,
    },
}

RELATIONSHIP_SECTION_RULES = {
    "love": {
        "love_emotional": {
            ("Sun", "Moon"): 1.0,
            ("Moon", "Moon"): 1.0,
            ("Venus", "Mars"): 1.0,
            ("Moon", "Venus"): 0.8,
        },
        "chemistry": {
            ("Mars", "Venus"): 1.0,
            ("Mars", "Mars"): 0.7,
        },
    },
    "business": {
        "communication": {
            ("Mercury", "Mercury"): 1.0,
            ("Sun", "Mercury"): 0.8,
        },
        "long_term": {
            ("Saturn", "Sun"): 0.9,
            ("Jupiter", "Saturn"): 0.8,
        },
    },
    "friendship": {
        "communication": {
            ("Mercury", "Mercury"): 1.0,
            ("Sun", "Sun"): 0.8,
        },
    },
    "family": {
        "love_emotional": {
            ("Moon", "Moon"): 1.0,
            ("Sun", "Moon"): 0.9,
        },
      
    },
}

HOUSE_LABELS = {
    1: {"roman": "I",     "name": "1st House", "theme": "Self"},
    2: {"roman": "II",    "name": "2nd House", "theme": "Values"},
    3: {"roman": "III",   "name": "3rd House", "theme": "Mind"},
    4: {"roman": "IV",    "name": "4th House", "theme": "Roots"},
    5: {"roman": "V",     "name": "5th House", "theme": "Joy"},
    6: {"roman": "VI",    "name": "6th House", "theme": "Health"},
    7: {"roman": "VII",   "name": "7th House", "theme": "Bonds"},
    8: {"roman": "VIII",  "name": "8th House", "theme": "Power"},
    9: {"roman": "IX",    "name": "9th House", "theme": "Growth"},
    10: {"roman": "X",    "name": "10th House", "theme": "Career"},
    11: {"roman": "XI",   "name": "11th House", "theme": "Hopes"},
    12: {"roman": "XII",  "name": "12th House", "theme": "Soul"},
}

OUTER_PLANETS = {
    "uranus": swe.URANUS,
    "neptune": swe.NEPTUNE,
    "pluto": swe.PLUTO,
}

CALCULATED_POINTS = {
    "north_node": swe.TRUE_NODE,
    "chiron": swe.CHIRON,
}