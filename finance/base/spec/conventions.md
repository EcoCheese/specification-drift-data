# Specification conventions

These rules apply to every file under `spec/`.

## Files

- `glossary.md` — every domain concept: term, code, synonyms, definition.
- `features/<feature>/requirements.md` — a short description of the feature, then its requirements, each with its acceptance criteria.
- `features/<feature>/tests.feature` — Gherkin scenarios for the acceptance criteria of the feature.

`<feature>` is a short lowercase name with hyphens: `order-returns`.

## Templates

Every file is written from its template in `templates/`: `requirements.md`, `tests.feature`, `glossary-entry.md`. A template that exists must be used.

If you need a kind of document that has no template, write it after the closest template, and tell the owner that the template is missing.

## Headers

Every requirements file starts with the header from its template, between `---` lines; `tests.feature` starts with the same fields as `#` comments. The header lists what the file is linked to: its feature, its requirements, the features it depends on. Keep it true: when you change a file, update its header in the same change.

## Identifiers

`REQ-NNN` for a requirement, `AC-NNN-k` for criterion k of requirement NNN, `TS-NNN-k-m` for scenario m of that criterion. Numbers run across the whole project, not per feature. Identifiers are stable: never reuse or renumber one, even after the element is removed.

## Requirements

A requirement statement is one EARS sentence about the system named in `docs/product.md`:

- `The <system> shall <response>.`
- `When <trigger>, the <system> shall <response>.`
- `While <state>, the <system> shall <response>.`
- `If <condition>, then the <system> shall <response>.`
- `Where <feature>, the <system> shall <response>.`

Use `shall not` for prohibitions. Give numbers with their units. One requirement says one thing.

An acceptance criterion is one line: `WHEN <condition> THEN the <system> SHALL <response>`, joined with `AND` where there are several conditions. Cover the normal case, the boundaries of every limit, and the case where the response must not happen.

## Terms

Use the glossary term for every domain concept. Add a new concept to the glossary before you use it. Declare a synonym in the glossary before you use it. One term means one concept; when a term is replaced, update every place that used the old one.

## Links

- Every requirement has at least one acceptance criterion; every acceptance criterion has at least one scenario, tagged with the criterion's id.
- `Depends on` of a requirement names the requirements whose results it uses.

When a requirement changes or is removed, update or remove its criteria and scenarios in the same change.
