---
name: docs-sync-bilingual
description: Maintain English-first documentation with synchronized Chinese translations in this repository. Use when changing docs under docs, root README files, or plugin documentation, and when verifying md and zh md pairing and index consistency.
---

# Docs Sync Bilingual

## Workflow

1. Identify changed English docs first.
2. Update paired Chinese docs with equivalent structure and decisions.
3. Keep English as canonical source and avoid mixed-language primary files.
4. Update index files when adding or moving docs.
5. Run script checks to detect missing pairs before finalizing.
6. Report changed files and any intentional gaps.

## Scope Rules

- Treat `*.md` as primary English docs.
- Treat `*.zh.md` as Chinese translation companions.
- Keep plugin docs under `docs/03-plugins` and `plugins` in sync with these rules.

## Validation

- Run `python3 scripts/check_pairs.py` in this skill directory.
- Fix both missing translation files and orphan translation files unless user explicitly accepts exceptions.

## Load Additional References

- Read `references/policy.md` for pairing rules and exceptions.
