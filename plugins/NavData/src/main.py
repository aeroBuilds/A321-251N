from __future__ import annotations
from pathlib import Path

# Note to self: project root is one level up from this file
#   <root>/src/main.py -> parents[1] == <root>
PROJECT_ROOT = Path(__file__).resolve().parents[1]

# Executes ``src/navdata/config.py`` so its paths are resolved and validated
def run_config() -> None:

    from navdata import config  # noqa: F401  (imports and runs config.py's top-level code)

# Executes custom parser
def run_parser() -> dict:

    from navdata.parser import export_all
    return export_all()

def retranslate_all() -> dict:

    run_config()
    return run_parser()

def main() -> None:

    # Retranslate all data
    written = retranslate_all()
    for name, path in written.items():
        print(f"Wrote {path} ({name})")

if __name__ == "__main__":
    main()
