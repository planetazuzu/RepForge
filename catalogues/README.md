# Optional exercise catalogue

`fitify-v1.json` supplies 937 exercise identities and their resistance/stretch
muscle scores, inspected from Fitify 1.136.0, catalogue database version 43.
It contains no account data, workout history, instructions, images or videos.

RepForge downloads this file only when **Download extended library** is selected.
The validated JSON is cached in local settings and included in existing backups.
The compact built-in library remains the default; 32 conservative source
references are included locally for its muscle details. Existing exercise IDs,
user edits and involvement weights are retained.

## Format

- `schema`: `repforge.exercise_library`; `version`: integer `1`.
- `source`: source name, package, app version and catalogue version.
- `exercises`: unique source `code`, display `name`, `exerciseType`, `resistance`
  and `stretch` maps. Scores must be integers from 1 to 10 with known muscle IDs.
- Empty maps mean unavailable source scores, not measured zero involvement.
- Source `hams` and shoulder labels are translated to RepForge's canonical IDs;
  abs, obliques, forearm flexors/extensors, hip abductors/adductors and the three
  neck regions are kept distinct.

The numbers are source intensity scores, not measured activation percentages or
muscle growth. Stretch scores never become resistance weights. For newly loaded
exercises, resistance scores are converted to the existing relative involvement
weight scale by multiplying by 10; existing exercises keep their weights.
Tied highest source scores remain tied. The source does not provide the app's
binary compound/isolation classification, so new entries use `other`. Entries
with zero source reps default to time-based logging; this is a logging default,
not evidence of a recorded hold duration.

Stable imported IDs use `fitify:<source code>`. The explicit built-in reference
map avoids duplicating 32 known movements; name similarity alone never merges
exercise variants. The full library currently produces 949 entries alongside
the 44 built-ins. The body diagram groups some source regions; numeric lists
retain all scores even where the artwork has no separate outline.

The download URL is the raw file on `r2.2.3`, so it works while the release PR
is still in draft. This catalogue does not implement Health Connect workout
import or repair movement identities missing from old Health Connect records.

Coach creation and updates accept `resistance_intensities` and
`stretch_intensities`, each a complete list of `{muscle, intensity}` pairs using
scores from 1 to 10. Legacy `muscle_activations` remains the resistance weight
representation on a 1–100 scale; do not supply both resistance representations.
All involved muscles can be recorded, and tied top resistance scores are valid.
Omitted datasets are preserved; an empty list clears that dataset. Stretch is
stored independently, included in backups, and never enters resistance load.
User/coach estimates are labelled separately from the Fitify reference scores.


## Additional sources and translation workflow

The unified multi-source import rules, per-record license/attribution requirements, Spanish-only publication policy, and translation-agent queue contract are documented in [IMPORT_AND_TRANSLATION_POLICY.md](IMPORT_AND_TRANSLATION_POLICY.md). The Fitify catalogue remains a separately declared source pending verification of redistribution permission.

## OpenExerciseDB import

The first additional source is OpenExerciseDB. Its data is published under CC BY-SA 4.0; the source's build tools are MIT-licensed. Exercise and translation records also retain their original wger license/author lineage, so RepForge preserves both the dataset license and the per-record provenance.

The importer is pinned to content version `202612021235` (stable release dated 2026-12-02: 909 records, 868 active). It validates the SQLite schema, content/schema version, and pinned record counts before exporting the source data into the unified JSON contract, including Spanish and original text, instructions, muscle roles, equipment, classification, per-record license metadata and translation status.

Run from the repository root:

```bash
python3 catalogues/import_openexercisedb.py
```

This generates `catalogues/openexercisedb-v1.json`. To inspect an already downloaded database without network access:

```bash
python3 catalogues/import_openexercisedb.py --database /path/to/openexercisedb.db
```

The generated records use `openexercisedb:<source-id>` IDs. Spanish text marked `ai_authored` or `ai_raw` is tagged `machine`; absent Spanish text is tagged `pending`; only source text marked `human` or `ai_reviewed` is tagged `reviewed`. The generated translation queue includes pending, machine-generated and review-needed records. `human`, `ai_reviewed` and `ai_authored` source statuses are treated as reviewed according to the upstream schema; `ai_raw` remains machine-generated, and `upstream_unreviewed` requires review. Missing record-level or Spanish-translation license metadata is also queued for legal review. Do not present machine-generated text as human-reviewed.

The import is a data-preparation step, not yet a replacement for Fitify's muscle-intensity loader: OpenExerciseDB supplies role-based muscle targets, not 1–10 intensity scores. Do not invent resistance weights to fit the legacy Fitify model. Runtime integration into exercise search/workout logging requires the exercise model to preserve role-based muscle targets, equipment, tracking type, descriptions and translation status directly.
