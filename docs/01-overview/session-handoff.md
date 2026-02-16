# Session Handoff (AI Context Recovery)

Last updated: `2026-02-16`

This file is the fast context-recovery entrypoint for future AI sessions.

## 1. Current Project State

- Repository is now a multi-plugin monorepo.
- Main plugin in progress: `plugins/pet-snippets`.
- Documentation policy:
  - English is default (`*.md`)
  - Chinese translation is parallel (`*.zh.md`)
- Nix development environment is configured at repo root.

## 2. Repository Structure Snapshot

```text
.
├── docs/
│   ├── 01-overview/
│   ├── 02-development/
│   ├── 03-plugins/
│   └── 04-publishing/
├── plugins/
│   └── pet-snippets/
├── scripts/
│   └── new-plugin.sh
├── flake.nix
├── flake.lock
└── package.json (npm workspaces)
```

## 3. pet-snippets Status

Implemented:

- Local-only snippet loading from `pet` source file.
- Fuzzy search + `tag:<name>` filter.
- Copy/Paste actions with configurable default action.
- Recency ranking via local metadata (`last_used_at`).
- Auto-refresh on source file changes.
- Custom extension icon + generation script.

Validated:

- `npm run lint` (workspace)
- `npm run build` (workspace)
- `nix flake show` (with proxy, if needed)

## 4. Key Decisions (Do Not Re-open by Default)

- No sync in current phase (`pet sync` is intentionally out of scope).
- `pet` is the only source of snippet content.
- Monorepo is preferred for future multi-plugin expansion.
- All docs must have English default and Chinese companion.

## 5. Next Session Quick Start

```bash
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897
cd <repo-root>
nix develop
npm run bootstrap
npm run dev:pet-snippets
```

## 6. Fast AI Prompt Templates

Use one of the following prompts at the start of a new AI session:

1. "Read `docs/01-overview/session-handoff.md` and continue from open tasks only."
2. "Use monorepo conventions from `docs/01-overview/conventions.md`; implement feature X in `plugins/pet-snippets`."
3. "Before coding, summarize current plugin status from `docs/03-plugins/pet-snippets/README.md` and then apply change Y."

## 7. Open Backlog (Suggested)

- Add CI matrix for changed plugins.
- Add `scripts/publish-plugin.sh` unified publish helper.
- Add additional plugin template with minimal Raycast scaffold.
- Evaluate additional plugins to add under `plugins/`.

