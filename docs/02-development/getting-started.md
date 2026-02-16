# Getting Started

## 1. Prerequisites

- Nix installed (recommended).
- Raycast installed on macOS.
- Optional proxy setup if GitHub/Nix downloads are slow.

## 2. Enter Development Shell

```bash
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897
cd <repo-root>
nix develop
```

## 3. Install Dependencies

```bash
npm run bootstrap
```

## 4. Develop a Plugin

```bash
plugin-dev pet-snippets
```

Equivalent workspace command:

```bash
npm run dev:pet-snippets
```

## 5. Quality Checks

```bash
npm run lint
npm run build
```

## 6. Common Commands

- Build one plugin: `npm run build:pet-snippets`
- Lint one plugin: `npm run lint:pet-snippets`
- Create plugin scaffold: `./scripts/new-plugin.sh <plugin-name>`

