# Archive data dictionary

The active data store is `data/archive.json`. Stable IDs connect records; display names are never used as relationship keys.

## Top-level collections

| Key | Meaning |
|---|---|
| `project` | Bibliographic metadata and extraction totals for the 1922 source volume. |
| `chapters` | The 18 chapter entries, including Chapter X. Each has a stable ID, Roman numeral, heading, subtitle, and PDF page bounds. |
| `front_sections` | Title/frontispiece, contents, epigraph, preface, second-edition note, glossary, map and footnotes. |
| `pages` | All 175 extracted pages with `pdf_page`, optional `printed_page`, `chapter_id` and searchable `text`. |
| `events` | Rule-extracted candidate passages, including dated historical references and conflict-related sentences. |
| `people`, `groups`, `locations` | Source-mentioned entity indexes with stable IDs, aliases and source evidence. These are not exhaustive or verified biographies. |
| `regions` | Broad non-geospatial navigation groupings. They do not represent precise borders or coordinates. |
| `relationships` | Source co-mention links between a person/group/location and an event record. |
| `glossary` | English source terms and their source-page references, ready for human-reviewed equivalents. |
| `completion_checklist` | Page-range coverage and editorial caveats for the source sections. |
| `external_language_resources` | Links used for Kurdish lexical and language-processing research. |
| `data_quality` | Extraction-method and scope notes. |

## Event record

An event candidate includes:

- `id`: stable record ID.
- `title`: evidence-led label; no battle title is invented where the source provides none.
- `date_start`, `date_end`: sortable numeric dates. Unknown dates are `null`. For multiple separate date mentions in one sentence, these fields do not imply a continuous range.
- `date_display`: source-facing text such as `1400`, `1910–1911`, `c. 1000 B.C.`, a comma-separated set of separate years, or `Date not established in the source`.
- `date_precision`: `exact`, `approximate`, `range`, `multiple-dates` or `unknown`.
- `date_mentions`: individual date expressions with their own raw text, numeric year/end-year, display and precision.
- `conflict_subtype`: wording-based passage label such as battle, siege, raid, feud, massacre, rebellion, invasion, campaign or war reference. It is not a verification that a distinct historical event occurred.
- `category`: broad candidate classification (`military-conflict`, `tribal-conflict`, `massacre-persecution`, `migration-displacement`, `political-event`, `religious-event`, `historical-reference`). It still requires editorial review.
- `location_ids`, `region_ids`, `person_ids`, `group_ids`: arrays of stable entity IDs matched in the source passage.
- `description`, `original_passage`: the extracted source sentence; `historical_context` preserves adjacent sentences for context.
- `source_chapter`, `chapter_id`, `printed_page`, `pdf_page`, `source_ref`: traceable source location.
- `source_kind`: heuristic distinction such as author observation, attributed account, author narrative/interpretation or legend/attributed tradition. Review before treating this as a final source criticism decision.
- `source_confidence`, `review_status`, `extraction_method`: extraction and editorial state, not certainty that the historical claim is true.
- `translations`: language placeholders/statuses for English, Badini, Sorani and Kurmanji.

## Entity and relationship records

Entities have `id`, `name`, `aliases`, `mention_count`, `source_pages`, `source_type`, `event_ids`, `chapters` and exact `evidence_passages` where captured. People additionally have `role` and `profile_note`; these are cautious index notes rather than biographies. Locations carry `coordinate_status` and may carry a broad `region` label. Coordinates are intentionally absent unless separately verified by future research.

A relationship record uses `from_id`, `from_type`, `to_id`, `to_type`, `relationship`, `source_event_id`, `pdf_page` and `review_status`. Current relationships are labelled `mentioned-together-in-source-passage` and must not be reinterpreted as a causal or social relationship without evidence.

## Translation override format

Browser-local overrides are stored under `cradleTranslations`, keyed by an entity/event/glossary ID or `page-N`, then by language key `badini`, `sorani` or `kurmanji`:

```json
{
  "page-7": {
    "badini": {
      "text": "",
      "status": "needs-human-translation"
    }
  }
}
```

Allowed status strings:

- `needs-human-translation`
- `machine-translated`
- `glossary-checked`
- `human-reviewed`
- `needs-correction`

Do not select `human-reviewed` unless a fluent reviewer has checked the translation. Legacy string-only overrides are treated as needing correction.
