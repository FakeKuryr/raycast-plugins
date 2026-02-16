---
name: raycast-plugin-dev
description: Develop and maintain Raycast extensions in this monorepo. Use when implementing or debugging commands under plugins, adjusting root workspace or flake tooling for plugin development, running raycast lint or build workflows, or preparing plugin metadata for Raycast Store submission.
---

# Raycast Plugin Dev

## Workflow

1. Read `docs/01-overview/session-handoff.md` and `docs/01-overview/conventions.md`.
2. Confirm scope before editing. Default to `plugins/pet-snippets` unless user requests another plugin.
3. Implement feature or fix in the smallest scope possible.
4. Validate changes using plugin-first checks, then workspace checks when shared files changed.
5. Update plugin docs when behavior changed.
6. Return results with file references and explicit residual risks.

## Validation

- Run plugin validation with `scripts/verify_plugin.sh` in this skill.
- Run workspace checks from repository root after cross-plugin or root-level changes:
  - `npm run lint`
  - `npm run build`
- When using Nix workflows, follow `docs/02-development/nix-workflow.md`.

## Troubleshooting Rules

- Remove reserved Raycast shortcuts if build warns that a shortcut is reserved.
- Keep command action shortcuts non-conflicting with Raycast defaults.
- Keep all user-facing docs English-first with paired Chinese translation.

## Load Additional References

- Read `references/commands.md` for command selection and command order.
- Read `docs/04-publishing/raycast-store.md` before any publish-readiness task.
