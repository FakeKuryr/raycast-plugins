# AI Skills Playbook for Plugin Development

This playbook defines reusable AI task patterns for this repository.

## Codex Runtime Skills (Current Machine)

If available in the running environment, these system skills can be invoked explicitly:

- `skill-creator`: create or update a Codex skill package.
- `skill-installer`: install curated or GitHub-hosted Codex skills.

Use these only when the task is about Codex skill authoring/installation, not normal plugin feature work.

## Repository Local Skills

The repository now contains executable skill folders under `skills/`:

- `skills/raycast-plugin-dev`
  - Trigger with `$raycast-plugin-dev`
  - Use for feature delivery, debugging, validation, and publishing prep for Raycast plugins
- `skills/docs-sync-bilingual`
  - Trigger with `$docs-sync-bilingual`
  - Use for English-first plus Chinese translation synchronization and pairing checks

## Install Repository Skills Remotely

When this repository is published on GitHub, install these skills directly into Codex:

```bash
python3 ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --repo <owner>/<repo> \
  --path skills/raycast-plugin-dev skills/docs-sync-bilingual \
  --ref main
```

Alternative URL form:

```bash
python3 ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --url https://github.com/<owner>/<repo>/tree/main/skills/raycast-plugin-dev
python3 ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --url https://github.com/<owner>/<repo>/tree/main/skills/docs-sync-bilingual
```

Notes:

- Install target defaults to `~/.codex/skills`.
- If the repository is private, configure `GITHUB_TOKEN` or `GH_TOKEN`.
- Restart Codex after installation to load new skills.

## Skill 1: Plugin Feature Delivery

Use when implementing a feature in one plugin.

Input prompt template:

```text
Use monorepo conventions from docs/01-overview/conventions.md.
Implement <feature> in plugins/<plugin-name>.
Run lint/build and summarize changed files.
```

Expected AI output:

- Code changes in plugin scope only.
- Updated plugin docs if behavior changes.
- Verification commands and results.

## Skill 2: Cross-Doc Synchronization

Use when requirements or behavior changes.

Input prompt template:

```text
Update docs/03-plugins/<plugin>/requirements.md and implementation.md.
Keep English as default and add/update *.zh.md translations.
```

Expected AI output:

- English and Chinese docs both updated.
- No mixed-language primary docs.

## Skill 3: Nix + Workspace Maintenance

Use when adding tools, scripts, or repo-level workflows.

Input prompt template:

```text
Update flake.nix and root package.json workspace scripts for <goal>.
Validate with nix flake show and npm run lint/build.
```

Expected AI output:

- Root tooling updates with verification logs.
- Compatibility preserved for existing plugins.

## Skill 4: New Plugin Bootstrap

Use when creating a new plugin.

Input prompt template:

```text
Use scripts/new-plugin.sh to scaffold <plugin-name>.
Then add minimal buildable Raycast extension files.
```

Expected AI output:

- `plugins/<plugin-name>/...` scaffold
- `docs/03-plugins/<plugin-name>/...` docs scaffold (EN + ZH)
- Successful lint/build for new plugin

## Skill 5: Publish Readiness

Use before submitting to Raycast Store.

Input prompt template:

```text
Prepare plugins/<plugin-name> for Raycast Store publish.
Run lint/build, verify package metadata, and list remaining blockers.
```

Expected AI output:

- Metadata check (`author`, `categories`, commands, icon)
- Publish command checklist
- Risk list (if any)

## Session Resume Shortcut

Always start from:

1. `docs/01-overview/session-handoff.md`
2. `docs/01-overview/conventions.md`
3. target plugin docs under `docs/03-plugins/<plugin-name>/`

## Session Kickoff Prompt (Copy/Paste)

```text
Read docs/01-overview/session-handoff.md first, then docs/01-overview/conventions.md.
Work only in plugins/pet-snippets unless I ask otherwise.
Current constraints: pet is the only data source; sync is out of scope.
Before coding, list implementation steps. After coding, run lint/build and report changed files with line references.
```
