# Raycast Plugins Monorepo

Monorepo for developing and publishing multiple Raycast-compatible plugins.

Language:
- Default docs: English (this file)
- Chinese docs: `README.zh.md` and `docs/**/*.zh.md`

## Repository Layout

```text
.
├── docs/                    # Architecture, workflows, publishing docs
├── plugins/                 # Individual plugin projects
│   └── pet-snippets/        # Current plugin
├── flake.nix                # Nix dev shell for the whole monorepo
└── package.json             # npm workspace entrypoint
```

## Quick Start

```bash
# Optional: set proxy for nix/network tooling
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897

cd <repo-root>
nix develop
npm run bootstrap
plugin-dev pet-snippets
```

## Workspace Commands

- `npm run bootstrap`: install dependencies for all plugins.
- `npm run build`: build all plugins that implement `build`.
- `npm run lint`: lint all plugins that implement `lint`.
- `npm run dev:pet-snippets`: develop a specific plugin.

## Documentation Index

- `docs/README.md`
- `docs/README.zh.md`

## Scaffold New Plugin

```bash
./scripts/new-plugin.sh <plugin-name>
```
