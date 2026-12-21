from pathlib import Path

# Locate and specify the X-Plane installation; only specific to this setup for now
XPLANE_ROOT = Path("/Users/lukas/X-Plane 12")

if not XPLANE_ROOT.is_dir():
    raise FileNotFoundError("X-Plane 12 installation not found.")

# Location of navigation data files
NAVDATA_DIR = XPLANE_ROOT / "Resources" / "default data"

NAV_FILES = {
    "nav": NAVDATA_DIR / "earth_nav.dat",
    "fix": NAVDATA_DIR / "earth_fix.dat",
    "awy": NAVDATA_DIR / "earth_awy.dat",
    "hold": NAVDATA_DIR / "earth_hold.dat",
    "mora": NAVDATA_DIR / "earth_mora.dat",
    "msa": NAVDATA_DIR / "earth_msa.dat",
}

# Airport procedures data
CIFP_DIR = NAVDATA_DIR / "CIFP"

# Airport and runway loactions data
APT_DAT = (
    XPLANE_ROOT
    / "Global Scenery"
    / "Global Airports"
    / "Earth nav data"
    / "apt.dat"
)
