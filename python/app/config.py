import os
import swisseph as swe

# Get project root
BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# Set ephemeris path from env or default
ephe_path_env = os.getenv("EPHE_PATH", "ephe")

if not os.path.isabs(ephe_path_env):
    EPHE_PATH = os.path.join(BASE_DIR, ephe_path_env.lstrip('./'))
else:
    EPHE_PATH = ephe_path_env

EPHE_PATH = os.path.abspath(EPHE_PATH)

# Set the path IMMEDIATELY
swe.set_ephe_path(EPHE_PATH)

print(f"🔧 Config: Swiss Ephemeris path set to: {EPHE_PATH}")
