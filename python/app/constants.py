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

# All planets (including outer planets)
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

# Planet weights for elemental balance
PLANET_WEIGHTS = {
    "Sun": 3, "Moon": 3, "Mercury": 2, "Venus": 2, "Mars": 2,
    "Jupiter": 1, "Saturn": 1, "Uranus": 1, "Neptune": 1, "Pluto": 1
}

# Sign elements
SIGN_ELEMENTS = {
    "Aries": "Fire", "Taurus": "Earth", "Gemini": "Air", "Cancer": "Water",
    "Leo": "Fire", "Virgo": "Earth", "Libra": "Air", "Scorpio": "Water",
    "Sagittarius": "Fire", "Capricorn": "Earth", "Aquarius": "Air", "Pisces": "Water"
}

# Element colors
ELEMENT_COLORS = {
    "Fire": "#FF6B6B",
    "Earth": "#4CAF50",
    "Air": "#4A90D9",
    "Water": "#6366F1"
}

# Element traits
ELEMENT_TRAITS = {
    "Fire": ["Passion", "Energy", "Leadership", "Creativity"],
    "Earth": ["Stability", "Practicality", "Patience", "Reliability"],
    "Air": ["Communication", "Intellect", "Adaptability", "Curiosity"],
    "Water": ["Intuition", "Emotion", "Empathy", "Sensitivity"]
}

# Planetary hours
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
