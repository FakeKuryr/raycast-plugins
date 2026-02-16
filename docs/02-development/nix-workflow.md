# Nix Workflow

## Goal

Use `flake.nix` to provide a reproducible development environment for all plugins in this monorepo.

## What the Shell Provides

- Node.js 22
- Python 3 + Pillow (for icon generation scripts)
- `git`, `ripgrep`, `fd`, `jq`
- Automatic PATH injection for `plugins/*/node_modules/.bin`
- Convenience shell functions:
  - `plugin-dev <name>`
  - `plugin-build <name>`
  - `plugin-lint <name>`

## Common Commands

```bash
cd <repo-root>
nix develop
```

Enter plugin-focused shell:

```bash
nix develop .#pet-snippets
```

## Proxy Tips

If `nix` input downloads timeout:

```bash
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897
```

## Troubleshooting

- `nix flake show` timeout:
  - verify proxy availability
  - rerun `nix flake show .`
- `ray` command not found in shell:
  - run `npm run bootstrap`
  - verify `plugins/<name>/node_modules` is installed

