# Engineering Conventions

## Branch and PR Naming

- Use one branch per feature.
- Include plugin name in PR title when applicable (example: `pet-snippets: add tag quick filter`).

## Code Conventions

- Plugin code goes under `plugins/<name>/src`.
- Plugin assets go under `plugins/<name>/assets`.
- Plugin-local scripts go under `plugins/<name>/scripts`.

## Documentation Conventions

- Default documentation language is English (`*.md`).
- Chinese translations should be added as parallel `*.zh.md` files.
- Shared docs belong to root `docs/`.
- Plugin-specific docs belong to `docs/03-plugins/<name>/`.
- Keep plugin README files concise and action-oriented.

## Verification Conventions

Before merging, run:

- `npm run lint`
- `npm run build`

