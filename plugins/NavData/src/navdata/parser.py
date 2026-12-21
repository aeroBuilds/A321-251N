from __future__ import annotations
import json
from pathlib import Path
from typing import Iterable
from navdata.config import NAV_FILES

# Project root is two levels up from this file:
#   <root>/src/navdata/parser.py -> parents[2] == <root>
PROJECT_ROOT = Path(__file__).resolve().parents[2]
DATABASE_DIR = PROJECT_ROOT / "database"

def _skip_header(line: str) -> bool:

    stripped = line.strip()
    if not stripped:
        return True

    # Skip file origin markers, version headers and end-of-file markers
    return stripped in {"I", "A", "99"} or " Version " in stripped

def _to_float(value: str) -> float | None:
    try:
        return float(value)
    except (TypeError, ValueError):
        return None

def _to_int(value: str) -> int | None:
    try:
        return int(value)
    except (TypeError, ValueError):
        return None

def _write_json(name: str, records: Iterable[dict]) -> Path:

    # Write records to database/<name>.json and return the path
    DATABASE_DIR.mkdir(parents=True, exist_ok=True)
    out_path = DATABASE_DIR / f"{name}.json"
    payload = list(records)
    out_path.write_text(
        json.dumps(payload, separators=(",", ":"), ensure_ascii=False) + "\n",
        encoding="utf-8"
    )

    return out_path

def parse_navaids() -> Path:

    # Parse earth_nav.dat (radio navigation facilities)
    source = NAV_FILES["nav"]
    records: list[dict] = []
    with source.open("r", encoding="utf-8", errors="replace") as handle:
        for line in handle:
            if _skip_header(line):
                continue
            parts = line.split()
            if len(parts) < 11:
                continue
            records.append(
                {
                    "record_type": _to_int(parts[0]),
                    "latitude": _to_float(parts[1]),
                    "longitude": _to_float(parts[2]),
                    "elevation_ft": _to_int(parts[3]),
                    "frequency": _to_int(parts[4]),
                    "class_or_range": _to_int(parts[5]),
                    "variation_or_flags": _to_float(parts[6]),
                    "ident": parts[7],
                    "terminal_region": parts[8],
                    "region": parts[9],
                    "name": " ".join(parts[10:]),
                }
            )
    return _write_json("nav", records)

def parse_fixes() -> Path:

    # Parse earth_fix.dat (fixes / waypoints)
    source = NAV_FILES["fix"]
    records: list[dict] = []
    with source.open("r", encoding="utf-8", errors="replace") as handle:
        for line in handle:
            if _skip_header(line):
                continue
            parts = line.split()
            if len(parts) < 6:
                continue
            records.append(
                {
                    "latitude": _to_float(parts[0]),
                    "longitude": _to_float(parts[1]),
                    "ident": parts[2],
                    "terminal_region": parts[3],
                    "region": parts[4],
                    "waypoint_type": _to_int(parts[5]),
                    "name": " ".join(parts[6:]) if len(parts) > 6 else parts[2],
                }
            )
    return _write_json("fix", records)

def parse_airways() -> Path:

    # Parse earth_awy.dat (airway segments)
    source = NAV_FILES["awy"]
    records: list[dict] = []
    with source.open("r", encoding="utf-8", errors="replace") as handle:
        for line in handle:
            if _skip_header(line):
                continue
            parts = line.split()
            if len(parts) < 11:
                continue
            records.append(
                {
                    "ident_from": parts[0],
                    "region_from": parts[1],
                    "type_from": _to_int(parts[2]),
                    "ident_to": parts[3],
                    "region_to": parts[4],
                    "type_to": _to_int(parts[5]),
                    "direction": parts[6],
                    "level": _to_int(parts[7]),
                    "minimum_altitude_ft": (
                        _to_int(parts[8]) * 100
                        if _to_int(parts[8]) is not None else None
                    ),
                    "maximum_altitude_ft": (
                        _to_int(parts[9]) * 100
                        if _to_int(parts[9]) is not None else None
                    ),
                    "airways": parts[10].split("-"),
                }
            )
    return _write_json("awy", records)

def parse_holds() -> Path:

    # Parse earth_hold.dat (holding patterns)
    source = NAV_FILES["hold"]
    records: list[dict] = []
    with source.open("r", encoding="utf-8", errors="replace") as handle:
        for line in handle:
            if _skip_header(line):
                continue
            parts = line.split()
            if len(parts) < 11:
                continue
            records.append(
                {
                    "ident": parts[0],
                    "region": parts[1],
                    "terminal_region": parts[2],
                    "waypoint_type": _to_int(parts[3]),
                    "inbound_course": _to_float(parts[4]),
                    "leg_time_minutes": _to_float(parts[5]),
                    "leg_distance_nm": _to_float(parts[6]),
                    "direction": parts[7],
                    "min_altitude_ft": _to_int(parts[8]),
                    "max_altitude_ft": _to_int(parts[9]),
                    "speed_limit_kts": _to_int(parts[10]),
                }
            )
    return _write_json("hold", records)

def parse_mora() -> Path:

    # Parse earth_mora.dat (minimum off-route altitude grid)
    source = NAV_FILES["mora"]
    records: list[dict] = []
    with source.open("r", encoding="utf-8", errors="replace") as handle:
        for line in handle:
            if _skip_header(line):
                continue
            parts = line.split()
            if len(parts) < 32:
                continue
            records.append(
                {
                    "latitude_sector": _to_int(parts[0]),
                    "longitude_sector": _to_int(parts[1]),
                    "altitudes_ft": [_to_int(value) for value in parts[2:32]],
                }
            )
    return _write_json("mora", records)

def parse_msa() -> Path:

    # Parse earth_msa.dat (minimum sector altitude records)
    source = NAV_FILES["msa"]
    records: list[dict] = []
    with source.open("r", encoding="utf-8", errors="replace") as handle:
        for line in handle:
            if _skip_header(line):
                continue
            parts = line.split()
            if len(parts) < 8:
                continue

            sectors = []

            for index in range(5, len(parts) - 2, 3):
                bearing = _to_int(parts[index])
                altitude = _to_int(parts[index + 1])
                radius = _to_int(parts[index + 2])

                if bearing == 0 and altitude == 0 and radius == 0:
                    break

                sectors.append(
                    {
                        "bearing": bearing,
                        "altitude_ft": altitude,
                        "radius_nm": radius,
                    }
                )

            records.append(
                {
                    "waypoint_type": _to_int(parts[0]),
                    "ident": parts[1],
                    "region": parts[2],
                    "terminal_region": parts[3],
                    "bearing_reference": parts[4],
                    "sectors": sectors,
                }
            )
    return _write_json("msa", records)


def parse_airports() -> Path:

    # Parse apt.dat (airport and runway locations)
    from navdata.config import APT_DAT

    source = APT_DAT
    records: list[dict] = []
    with source.open("r", encoding="utf-8", errors="replace") as handle:
        for line in handle:
            if _skip_header(line) or line.startswith("#"):
                continue
            parts = line.split()
            if not parts:
                continue
            records.append(
                {
                    "record": _to_int(parts[0]),
                    "fields": parts[1:],
                }
            )
    return _write_json("airports", records)


def parse_cifp() -> Path:

    # Parse airport procedure data from the CIFP directory
    from navdata.config import CIFP_DIR

    records: list[dict] = []
    if CIFP_DIR.is_dir():
        for cifp_file in sorted(CIFP_DIR.iterdir()):
            if not cifp_file.is_file():
                continue
            with cifp_file.open("r", encoding="utf-8", errors="replace") as handle:
                for line in handle:
                    line = line.rstrip("\r\n")
                    if not line:
                        continue

                    record_type, separator, payload = line.partition(":")
                    if not separator:
                        continue

                    if payload.endswith(";"):
                        payload = payload[:-1]

                    groups = [
                        group.split(",")
                        for group in payload.split(";")
                    ]

                    records.append(
                        {
                            "source": cifp_file.name,
                            "record": record_type,
                            "groups": groups,
                        }
                    )
    return _write_json("cifp", records)

# Map of every translatable .dat file to its respective parser function.
PARSERS = {
    "nav": parse_navaids,
    "fix": parse_fixes,
    "awy": parse_airways,
    "hold": parse_holds,
    "mora": parse_mora,
    "msa": parse_msa,
    "airports": parse_airports,
    "cifp": parse_cifp,
}

def export_all() -> dict[str, Path]:

    # Parse every .dat file and export it to JSON in the database directory
    DATABASE_DIR.mkdir(parents=True, exist_ok=True)
    written: dict[str, Path] = {}
    for name, parser in PARSERS.items():
        written[name] = parser()
    return written

def main() -> None:

    # Entry point where parser is used directly
    written = export_all()
    for name, path in written.items():
        print(f"Wrote {path} ({name})")

if __name__ == "__main__":
    main()
