# Raycast Store Publishing

## Scope

This guide applies to any plugin under `plugins/*` that is intended for Raycast Store release.

## Pre-publish Checklist

From repository root:

```bash
nix develop
npm run lint
npm run build
```

For one plugin (`pet-snippets` example):

```bash
npm run lint:pet-snippets
npm run build:pet-snippets
```

Verify plugin `package.json` includes at least:

- `name`, `title`, `description`, `icon`, `author`
- `categories`
- `commands`
- dependency on `@raycast/api`

## Publish Command

```bash
cd plugins/pet-snippets
npm run publish
```

Notes:

- This triggers Raycast's publishing flow and creates a PR to `raycast/extensions`.
- After review and merge, users can install from Raycast Store.

## Notes and Caveats

- `author` must match your Raycast account handle.
- Icon must satisfy Raycast requirements (512x512).
- In public repositories, never commit tokens/keys or personal secrets.

