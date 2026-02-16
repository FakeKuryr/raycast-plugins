# Repository Structure

## Purpose

This repository manages multiple Raycast plugins in one monorepo, with:

- Independent plugin development, build, and release flows.
- Clear documentation layers for easy long-term scaling.
- Shared tooling (`nix` and npm workspaces) maintained at the repository root.

## Directory Layout

```text
.
├── docs/
│   ├── 01-overview/
│   ├── 02-development/
│   ├── 03-plugins/
│   └── 04-publishing/
├── plugins/
│   └── <plugin-name>/
│       ├── package.json
│       ├── src/
│       ├── assets/
│       ├── README.md
│       └── CHANGELOG.md
├── flake.nix
├── flake.lock
└── package.json
```

## Plugin Naming Rules

- Plugin directory: `plugins/<kebab-case-name>`.
- Extension `name` in `package.json`: align with directory naming when practical.
- Each plugin must include:
  - `README.md`
  - `README.zh.md`
  - `CHANGELOG.md`
  - `CHANGELOG.zh.md`
  - `package.json`
  - `src/`
  - `assets/`

## Documentation Ownership Rules

- Cross-plugin/general documentation lives in root `docs/`.
- Plugin-specific documentation lives in `docs/03-plugins/<plugin-name>/`.
- Keep plugin directory docs focused on usage/development; avoid storing large process docs there.
