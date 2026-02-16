# Plugin Docs Index

This section stores requirements, design, runtime, and publishing docs for each plugin.

## Existing Plugins

- `pet-snippets`
  - Entry docs: `docs/03-plugins/pet-snippets/README.md`
  - Chinese entry docs: `docs/03-plugins/pet-snippets/README.zh.md`
  - Requirements (PRD): `docs/03-plugins/pet-snippets/requirements.md`
  - Requirements (Chinese): `docs/03-plugins/pet-snippets/requirements.zh.md`
  - Technical design (TDD): `docs/03-plugins/pet-snippets/implementation.md`
  - Technical design (Chinese): `docs/03-plugins/pet-snippets/implementation.zh.md`

## For New Plugins

Create `docs/03-plugins/<plugin-name>/` with at least:

- `README.md` (English default)
- `README.zh.md`
- `requirements.md`
- `requirements.zh.md`
- `implementation.md`
- `implementation.zh.md`

Recommended first step:

```bash
./scripts/new-plugin.sh <plugin-name>
```

