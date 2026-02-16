# Bilingual Docs Policy

## Canonical Language Rule

- Keep English docs as canonical sources (`*.md`).
- Keep Chinese docs as translation companions (`*.zh.md`).

## Pairing Rule

- Every tracked English documentation file in scope should have a Chinese companion.
- Companion naming pattern:
  - `file.md` -> `file.zh.md`

## In-Scope Locations

- `docs/`
- `plugins/` documentation files (for example README and changelog files)
- repository root README files

## Index Update Rule

- Update related index files whenever adding, renaming, or deleting docs.
- Keep links valid for both English and Chinese variants.

## Reporting Rule

- Report missing companions and orphan translations explicitly.
- Record intentional exceptions only when user confirms them.
