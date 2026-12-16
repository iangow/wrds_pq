"""Refresh Parquet tables with this checkout's private .env and db2pq archives."""

import argparse
from datetime import datetime, timezone
from pathlib import Path
import runpy
from unittest.mock import patch

import db2pq
from db2pq.files.parquet import get_modified_pq
from db2pq.files.timestamps import parse_last_modified
from dotenv import dotenv_values

ROOT = Path(__file__).resolve().parent


def book_tables(update):
    """Refresh the working copies of the 22 tables used to prepare the books."""
    update("ccmxpf_lnkhist", "crsp", col_types={"lpermno": "int32", "lpermco": "int32"})
    for table in ("stocknames", "dsi", "comphist", "dsedelist", "dseexchdates",
                  "dsedist", "msi", "mse", "msf", "erdport1", "dsf"):
        update(table, "crsp")
    update("factors_daily", "ff")
    for table in ("company", "funda", "funda_fncd", "fundq", "r_auditors",
                  "idx_daily", "aco_pnfnda"):
        update(table, "comp")
    for table in ("seg_customer", "names_seg"):
        update(table, "compseg")


def archive_folder(path):
    # An online-only Dropbox file can look like an empty local file.
    if not path.exists():
        return
    if path.stat().st_size == 0:
        raise ValueError("empty or online-only file")
    stamp = get_modified_pq(path)
    try:
        suffix = parse_last_modified(stamp) if stamp else "unknown_modified"
    except ValueError:
        suffix = "unknown_modified"
    if (path.parent / "archive" / f"{path.stem}_{suffix}.parquet").exists():
        # Two different files can have the same embedded source date. db2pq
        # creates the alternate directory only if an update is needed.
        return "archive/" + datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("scripts", nargs="*", type=Path, help="e.g. comp/update_comp.py")
    parser.add_argument("--book-tables", action="store_true", help="check the 22 working copies")
    parser.add_argument("--dry-run", action="store_true", help="check local inputs without WRDS")
    args = parser.parse_args()
    scripts = sorted(ROOT.glob("*/update_*.py"))
    if args.scripts and args.book_tables:
        parser.error("Choose either --book-tables or schema scripts")
    if not args.scripts and not args.book_tables:
        args.scripts = scripts
    for script in args.scripts:
        if script.resolve() not in scripts:
            parser.error(f"Expected a schema update script in {ROOT}: {script}")
    settings = dotenv_values(ROOT / ".env")
    if not settings.get("WRDS_ID") or not settings.get("DATA_DIR"):
        parser.error("Set WRDS_ID and DATA_DIR in this repository's private .env")
    data = Path(settings["DATA_DIR"]).expanduser().resolve(strict=True)
    if not data.is_dir():
        parser.error("DATA_DIR must point to the working Parquet directory")
    print(f"Working directory: {data}")
    original = db2pq.wrds_update_pq
    failures = []

    def update(table_name, schema, **options):
        name = f"{schema}.{table_name}"
        output = options.get("alt_table_name") or table_name
        try:
            archive_dir = archive_folder(data / schema / f"{output}.parquet")
            if args.dry_run:
                print(name)
                return
            return original(table_name, schema, wrds_id=settings["WRDS_ID"],
                            data_dir=str(data), archive=True, archive_dir=archive_dir, **options)
        except Exception as exc:
            print(f"{name}: {type(exc).__name__}: {exc}")
            failures.append(name)

    if args.book_tables:
        book_tables(update)
    # The schema scripts import wrds_update_pq directly. Limit the override
    # to their execution so direct calls elsewhere keep db2pq's defaults.
    with patch.object(db2pq, "wrds_update_pq", update):
        for script in args.scripts:
            try:
                runpy.run_path(str(script), run_name="__main__")
            except Exception as exc:
                print(f"{script.name}: {type(exc).__name__}: {exc}")
                failures.append(script.name)
    if failures:
        raise SystemExit(f"{len(failures)} skipped or failed. See messages above.")


if __name__ == "__main__":
    main()
