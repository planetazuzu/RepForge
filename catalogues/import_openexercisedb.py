#!/usr/bin/env python3
"""Import the pinned OpenExerciseDB SQLite release into RepForge's unified JSON format.

This is a build-time importer; the app does not fetch third-party data at runtime.
Only the Spanish translation is intended for display. Original text and provenance
are retained for the translation agent and audit trail.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sqlite3
import sys
import urllib.request
from pathlib import Path
from typing import Any

SOURCE = "OpenExerciseDB"
SOURCE_REPO = "https://github.com/rfivesix/OpenExerciseDB"
ATTRIBUTION = f"{SOURCE_REPO}/blob/main/ATTRIBUTION.md"
LICENSE = "CC-BY-SA-4.0"
LICENSE_URL = "https://creativecommons.org/licenses/by-sa/4.0/"
PINNED_CONTENT_VERSION = "202612021235"
PINNED_DATABASE_SHA256 = "dbd074a1b21c35e082cad74c4d56ccb97b18890b5130e4f3a6dc0a4ce0d46a52"
DATABASE_URL = (
    "https://github.com/rfivesix/OpenExerciseDB/releases/download/"
    "catalog-stable/openexercisedb.db"
)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--database", type=Path, help="Use a previously downloaded SQLite file.")
    parser.add_argument(
        "--output",
        type=Path,
        default=Path(__file__).with_name("openexercisedb-v1.json"),
    )
    parser.add_argument(
        "--allow-version-change",
        action="store_true",
        help="Accept a release other than the pinned content version.",
    )
    return parser.parse_args()


def download_database(destination: Path) -> None:
    request = urllib.request.Request(
        DATABASE_URL,
        headers={"User-Agent": "RepForge-catalog-import/1.0"},
    )
    with urllib.request.urlopen(request, timeout=60) as response:
        if response.status != 200:
            raise RuntimeError(f"OpenExerciseDB download failed: HTTP {response.status}")
        digest = hashlib.sha256()
        total = 0
        with destination.open("wb") as output:
            while chunk := response.read(1024 * 1024):
                total += len(chunk)
                if total > 64 * 1024 * 1024:
                    raise RuntimeError("OpenExerciseDB database exceeds 64 MiB.")
                digest.update(chunk)
                output.write(chunk)
    actual_digest = digest.hexdigest()
    if actual_digest != PINNED_DATABASE_SHA256:
        destination.unlink(missing_ok=True)
        raise RuntimeError(
            "OpenExerciseDB checksum mismatch: "
            f"expected {PINNED_DATABASE_SHA256}, got {actual_digest}"
        )
    print(f"Downloaded {total:,} bytes (SHA-256 {actual_digest})", file=sys.stderr)


def rows(connection: sqlite3.Connection, query: str, params: tuple = ()) -> list[sqlite3.Row]:
    return list(connection.execute(query, params))


def optional_json(value: Any) -> Any:
    if value is None or value == "":
        return None
    if isinstance(value, str):
        try:
            return json.loads(value)
        except json.JSONDecodeError:
            return value
    return value


EXPECTED_EXERCISE_COUNT = 909
EXPECTED_ACTIVE_COUNT = 868

REQUIRED_COLUMNS = {
    "metadata": {"key", "value"},
    "exercises": {
        "id", "slug", "status", "modality", "mechanic", "movement_pattern",
        "laterality", "difficulty", "tracking_type", "load_mode",
        "supports_added_weight", "primary_equipment", "body_region",
        "upstream_source", "upstream_id", "upstream_license",
        "upstream_license_author",
    },
    "exercise_translations": {
        "exercise_id", "language_code", "name", "description", "instructions",
        "cues", "common_mistakes", "search_terms", "status", "source_lang",
        "license", "license_author",
    },
    "exercise_muscles": {"exercise_id", "muscle_id", "role", "contribution"},
    "exercise_equipment": {"exercise_id", "equipment_id", "kind"},
    "exercise_tags": {"exercise_id", "tag"},
}


def validate_schema(connection: sqlite3.Connection) -> None:
    tables = {
        row["name"]
        for row in rows(connection, "SELECT name FROM sqlite_master WHERE type = 'table'")
    }
    missing_tables = set(REQUIRED_COLUMNS) - tables
    if missing_tables:
        raise ValueError(f"Database is missing required tables: {sorted(missing_tables)}")
    for table, required in REQUIRED_COLUMNS.items():
        actual = {row["name"] for row in rows(connection, f"PRAGMA table_info({table})")}
        missing = required - actual
        if missing:
            raise ValueError(f"Table {table} is missing columns: {sorted(missing)}")


def export_catalog(database: Path, output: Path, allow_version_change: bool = False) -> dict:
    connection = sqlite3.connect(f"file:{database.resolve()}?mode=ro", uri=True)
    connection.row_factory = sqlite3.Row
    try:
        integrity = connection.execute("PRAGMA quick_check").fetchone()[0]
        if integrity != "ok":
            raise ValueError(f"SQLite integrity check failed: {integrity}")
        validate_schema(connection)
        metadata = {
            row["key"]: row["value"]
            for row in rows(connection, "SELECT key, value FROM metadata")
        }
        version = str(metadata.get("version", ""))
        schema_version = int(metadata.get("schema_version", "0"))
        if not version:
            raise ValueError("Database is missing metadata.version.")
        if version != PINNED_CONTENT_VERSION and not allow_version_change:
            raise ValueError(
                f"Unexpected OpenExerciseDB version {version}; expected "
                f"{PINNED_CONTENT_VERSION}. Review the release before changing the pin."
            )
        if schema_version < 2:
            raise ValueError(f"Unsupported OpenExerciseDB schema version: {schema_version}")

        exercises = rows(connection, "SELECT * FROM exercises ORDER BY id")
        if len(exercises) != EXPECTED_EXERCISE_COUNT and not allow_version_change:
            raise ValueError(
                f"Unexpected exercise count {len(exercises)}; expected "
                f"{EXPECTED_EXERCISE_COUNT} for pinned release."
            )
        active_count = sum(1 for item in exercises if item["status"] == "active")
        if active_count != EXPECTED_ACTIVE_COUNT and not allow_version_change:
            raise ValueError(
                f"Unexpected active exercise count {active_count}; expected "
                f"{EXPECTED_ACTIVE_COUNT} for pinned release."
            )
        records: list[dict] = []
        translation_queue: list[dict] = []
        for exercise in exercises:
            exercise_id = str(exercise["id"])
            translations = rows(
                connection,
                """SELECT language_code, name, description, instructions, cues,
                          common_mistakes, search_terms, status, source_lang,
                          license, license_author
                   FROM exercise_translations
                   WHERE exercise_id = ?
                   ORDER BY language_code""",
                (exercise_id,),
            )
            texts = {
                item["language_code"]: {
                    "name": item["name"],
                    "description": item["description"],
                    "instructions": optional_json(item["instructions"]) or [],
                    "cues": optional_json(item["cues"]) or [],
                    "commonMistakes": optional_json(item["common_mistakes"]) or [],
                    "searchTerms": optional_json(item["search_terms"]) or [],
                    "status": item["status"],
                    "sourceLanguage": item["source_lang"],
                    "license": item["license"],
                    "licenseAuthor": item["license_author"],
                }
                for item in translations
            }
            spanish = texts.get("es")
            english = texts.get("en")
            if spanish and spanish.get("name"):
                source_status = spanish.get("status")
                if source_status in ("human", "ai_reviewed"):
                    translation_status = "reviewed"
                elif source_status in ("ai_authored", "ai_raw"):
                    translation_status = "machine"
                else:
                    translation_status = "needs_review"
            else:
                translation_status = "pending"

            muscles = [
                {"id": item["muscle_id"], "role": item["role"], "contribution": item["contribution"]}
                for item in rows(
                    connection,
                    """SELECT muscle_id, role, contribution FROM exercise_muscles
                       WHERE exercise_id = ? ORDER BY role, muscle_id""",
                    (exercise_id,),
                )
            ]
            equipment = [
                {"id": item["equipment_id"], "kind": item["kind"]}
                for item in rows(
                    connection,
                    """SELECT equipment_id, kind FROM exercise_equipment
                       WHERE exercise_id = ? ORDER BY kind, equipment_id""",
                    (exercise_id,),
                )
            ]
            tags = [
                item["tag"]
                for item in rows(
                    connection,
                    "SELECT tag FROM exercise_tags WHERE exercise_id = ? ORDER BY tag",
                    (exercise_id,),
                )
            ]
            upstream_license = exercise["upstream_license"]
            spanish_license_missing = bool(
                spanish and spanish.get("name") and not spanish.get("license")
            )
            record = {
                "id": f"openexercisedb:{exercise_id}",
                "source": {
                    "name": SOURCE,
                    "repository": SOURCE_REPO,
                    "recordId": exercise_id,
                    "version": version,
                },
                "status": exercise["status"],
                "name": spanish["name"] if spanish and spanish.get("name") else None,
                "translationStatus": translation_status,
                "original": {
                    "language": "en",
                    "name": english["name"] if english else None,
                    "description": english["description"] if english else None,
                    "instructions": (english or {}).get("instructions") or [],
                },
                "spanish": spanish,
                "translations": texts,
                "classification": {
                    "slug": exercise["slug"],
                    "modality": exercise["modality"],
                    "mechanic": exercise["mechanic"],
                    "movementPattern": exercise["movement_pattern"],
                    "laterality": exercise["laterality"],
                    "difficulty": exercise["difficulty"],
                    "trackingType": exercise["tracking_type"],
                    "loadMode": exercise["load_mode"],
                    "supportsAddedWeight": bool(exercise["supports_added_weight"]),
                    "primaryEquipment": exercise["primary_equipment"],
                    "bodyRegion": exercise["body_region"],
                    "usageTags": tags,
                },
                "muscles": muscles,
                "equipment": equipment,
                "license": {
                    "reviewRequired": not bool(upstream_license),
                    "translationReviewRequired": spanish_license_missing,
                    "dataset": LICENSE,
                    "datasetUrl": LICENSE_URL,
                    "recordLicense": upstream_license,
                    "recordAuthor": exercise["upstream_license_author"],
                    "source": exercise["upstream_source"],
                    "sourceRecordId": exercise["upstream_id"],
                    "attribution": ATTRIBUTION,
                },
            }
            records.append(record)
            if (
                translation_status in ("pending", "needs_review", "machine")
                or not upstream_license
                or spanish_license_missing
            ):
                translation_queue.append({
                    "id": record["id"],
                    "sourceRecordId": exercise_id,
                    "sourceName": SOURCE,
                    "originalLanguage": "en",
                    "originalName": record["original"]["name"],
                    "originalDescription": record["original"]["description"],
                    "spanishCandidate": (spanish or {}).get("name"),
                    "translationStatus": translation_status,
                    "exerciseContext": record["classification"],
                    "muscles": muscles,
                    "equipment": equipment,
                    "license": record["license"],
                    "licenseReviewRequired": record["license"]["reviewRequired"],
                    "translationLicenseReviewRequired": spanish_license_missing,
                })

        catalog = {
            "schema": "repforge.unified_exercise_catalog",
            "version": 1,
            "source": SOURCE,
            "sourceVersion": version,
            "sourceSchemaVersion": schema_version,
            "sourceRepository": SOURCE_REPO,
            "license": LICENSE,
            "licenseUrl": LICENSE_URL,
            "attribution": ATTRIBUTION,
            "generatedAt": metadata.get("generated_at"),
            "records": records,
            "translationQueue": {
                "pending": sum(1 for item in translation_queue if item["translationStatus"] == "pending"),
                "needsReview": sum(1 for item in translation_queue if item["translationStatus"] == "needs_review"),
                "machine": sum(1 for item in translation_queue if item["translationStatus"] == "machine"),
                "licenseReview": sum(1 for item in records if item["license"]["reviewRequired"]),
                "translationLicenseReview": sum(
                    1 for item in records if item["license"]["translationReviewRequired"]
                ),
                "items": translation_queue,
            },
        }
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_text(json.dumps(catalog, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(
            f"Exported {len(records)} records; "
            f"{catalog['translationQueue']['pending']} pending Spanish translations; "
            f"{catalog['translationQueue']['machine']} machine translations awaiting review; "
            f"{catalog['translationQueue']['licenseReview']} records need license review."
        )
        return catalog
    finally:
        connection.close()


def main() -> int:
    args = parse_args()
    temporary = args.database is None
    database = args.database or args.output.with_suffix(".source.db")
    try:
        if temporary:
            download_database(database)
        export_catalog(database, args.output, args.allow_version_change)
        return 0
    except Exception as error:
        print(f"Import failed: {error}", file=sys.stderr)
        return 1
    finally:
        if temporary and database.exists():
            database.unlink()


if __name__ == "__main__":
    raise SystemExit(main())
