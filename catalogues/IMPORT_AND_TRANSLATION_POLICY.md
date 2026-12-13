# Unified exercise catalogue: import and translation policy

## Product decision

RepForge uses one unified exercise library. The app's user-facing language is Spanish only; there is no original-language switch.

Every imported exercise is retained with a stable, namespaced source identity. An exercise without an approved Spanish name is retained in the source catalogue and translation queue, but must not be presented to users under an English name. The app may expose pending items only in internal catalogue-maintenance tooling.

## Canonical record contract

The importer must preserve, at minimum:

- `id`: stable RepForge ID, namespaced by source (for example, `openexercisedb:123`, `wger:456`, `fitify:bb008_bench_press`).
- `source`: source name, source record ID, source URL and pinned source version/commit.
- `license`: SPDX/Creative Commons identifier or the source's exact license URL, plus author/attribution text. Keep this per record where the source does.
- `original`: original language, name and available descriptions/instructions.
- `translations.es`: Spanish name and any translated descriptions/instructions.
- `translationStatus`: one of `pending`, `machine`, `reviewed`, or `blocked`.
- `translationNotes`: optional context for ambiguous exercise names or terminology.
- Source facts such as muscles, equipment, movement pattern and tracking type, without inventing missing values.

A machine-generated translation is not considered reviewed. Only `reviewed` Spanish text is eligible for normal user-facing exercise selection. If a translation is missing, keep the record and add it to the agent queue; do not silently fall back to English.

## Sources and import eligibility

### OpenExerciseDB

- Repository: https://github.com/rfivesix/OpenExerciseDB
- Data license: CC BY-SA 4.0; build tooling is MIT.
- Its stable release publishes a SQLite catalogue and manifest. The 2026-12-02 `catalog-stable` release reports 868 active exercises and Spanish text coverage for all active records; Spanish is marked as machine-produced in that release.
- Import the exercise data with `catalogues/import_openexercisedb.py`, pinned to content version `202612021235`. The script downloads the release SQLite artifact, validates the content/schema version, and exports original + Spanish text, instructions, muscle roles, equipment, classification and per-record license metadata into `openexercisedb-v1.json`. Preserve upstream IDs, per-record provenance and attribution. Treat Spanish machine translations as `machine`, not `reviewed`. The generated queue includes `pending`, `machine`, and `needs_review` records.
- Any adaptations of CC BY-SA data must retain attribution and comply with the share-alike terms. Do not copy images/media unless their individual licenses are verified.

### wger

- API: https://wger.de/api/v2/
- Exercise data is licensed per record; wger documents CC BY-SA and individual records may have different license/author metadata.
- Prefer OpenExerciseDB as the initial normalized snapshot because it is derived from wger and already contains Spanish. Do not import both snapshots wholesale: that would duplicate records.
- If importing wger records not represented in the pinned OpenExerciseDB snapshot, preserve each record's license, author, attribution and source URL. Exclude records whose license/provenance cannot be resolved. Verify image/video licenses separately.

### Fitify

- Existing file: `catalogues/fitify-v1.json`.
- It declares Fitify 1.136.0/catalogue 43 as its source and contains 937 records, but this declaration does not establish redistribution permission.
- Do not expand or redistribute this dataset further until its data license or written permission is verified. Preserve the existing source metadata and flag its licensing status for review.

### MuscleWiki

- API terms: https://api.musclewiki.com/api-terms
- This is not a downloadable/offline catalogue source. The terms prohibit bulk export, redistribution and permanent storage; text metadata may be cached only within the stated time limit. Media has stricter restrictions.
- Do not bundle MuscleWiki records in RepForge's static catalogue or translation-agent queue. Do not send its content to an AI translation agent without separate written permission. A future live API integration would require an appropriate paid plan, compliant API-key handling, attribution and adherence to current caching/media terms.

## Duplicate handling

- Never overwrite source IDs.
- Use an explicit alias/canonical-ID table when two records are confirmed to describe the same movement.
- Do not merge based on name similarity alone. Equipment, grip, range of motion, laterality and movement variant may make two similarly named records distinct.
- Keep source-specific provenance and license attribution even when a canonical exercise aggregates multiple sources.

## Translation-agent queue

Generate the queue from records where Spanish text is missing or has status `pending`, `machine`, or `needs_review`. Include:

- RepForge ID and source ID;
- original name, language and source text;
- exercise context (equipment, muscles, movement pattern and tracking type);
- existing Spanish candidate, if any;
- license/provenance reference;
- translation status and review notes.

The agent must translate into natural Spanish used in Spain, preserve meaningful exercise distinctions, and avoid inventing instructions or anatomical facts. Its output remains `machine` until a human review step marks it `reviewed`.

## Release gate

Before publishing an imported source, validate schema, unique namespaced IDs, source version pinning, license/attribution completeness, Spanish status, duplicate aliases and exercise-model compatibility. Run formatter, analyzer and relevant tests. Do not claim the catalogue is ready until those checks have passed.


## Integration boundary

OpenExerciseDB's role-based muscle targets are not Fitify's 1–10 resistance/stretch intensity scores. Never coerce primary/secondary roles into invented percentages or intensities. The generated JSON is the canonical import artifact; runtime integration must extend the app exercise model and persistence to retain muscle roles, equipment, tracking type, descriptions, instructions, source identity and translation status. Until that is implemented, do not claim that OpenExerciseDB exercises are already available in workout selection.
