# CrossSnippet Technical Design (Local-Only)

Version: `v0.4`  
Objective: deliver an MVP that reads snippet content from local `pet` data only and runs on macOS + Linux.

## 1. Architecture Overview

- Data source layer reads snippet content from local `pet` files.
- UI layer is a single shared Raycast extension codebase.
- Runtime:
  - macOS: Raycast
  - Linux: Vicinae
- Invocation:
  - macOS global hotkey
  - Linux desktop hotkey bound to `vicinae://toggle`
- Local metadata stores usage ranking and preferences.

## 2. Key Design Decisions

- `pet` is the only snippet content source.
- No extension-managed sync (`pet sync`) and no remote backend calls.
- Scope focuses on search/copy/paste and keyboard speed.
- Reuse proven interaction patterns from Raycast's 2FA extension:
  - configurable default action order
  - recent-use ranking

## 3. Filesystem Layout

```text
~/.config/pet/
  snippets.toml               # source of truth, managed by pet

~/.config/cross-snippet/
  state.json                  # optional local usage metadata
```

- `snippets.toml` path is configurable in extension preferences.
- `state.json` stores non-content metadata (for example `last_used_at`).

## 4. Data Model Contract

### 4.1 Source model (`pet`)

- `description`: display title
- `command`: snippet body
- `tag`: optional string array

### 4.2 Runtime model

- `id`: stable key derived from snippet content
- `description`
- `command`
- `tag`
- `last_used_at`: local metadata only

### 4.3 Search read model

- searchable text = `description + command + joined(tag)`
- title priority = `description`
- subtitle = tags + usage metadata

## 5. Data Loading and Refresh

### 5.1 Base flow

- Load source file on command start.
- Parse TOML into runtime model.
- Build in-memory search index.

### 5.2 Refresh triggers

- Poll source file `mtime` every 2 seconds while command is active.
- Manual `Reload Snippets` action.

### 5.3 Error handling

- Missing file/parse failure shows actionable toast and error state.
- Invalid entries are skipped; command remains responsive.

## 6. Extension Implementation

### 6.1 Commands

- `Search Snippets` (primary)

### 6.2 Primary UX flow

1. Resolve pet source path from preferences.
2. Load and parse snippets.
3. Build or update in-memory index.
4. Render list with fuzzy filtering.
5. Actions: Copy, Paste, Show Raw, Filter by tag.
6. On Copy/Paste success, update `last_used_at` and reorder list.

### 6.3 UX behaviors from reference extension

- Configurable action order (`Copy` first or `Paste` first).
- Ranking prioritizes recent usage before lexical order.
- Keyboard-first action panel layout.

### 6.4 Query grammar

- plain text: global fuzzy match
- `tag:<name>`: tag-scoped filter

### 6.5 Performance strategy

- `mtime`-based reload to avoid reparsing on every keystroke.
- Search input debounce (30-50ms).
- Lazy write-back for `last_used_at`.

## 7. Platform Integration

### 7.1 macOS

- Install extension in Raycast.
- Bind global shortcut in Raycast preferences.

### 7.2 Linux

- Install extension in Vicinae.
- Bind desktop shortcut to `vicinae://toggle`.
- Optional direct deeplink to `Search Snippets`.

## 8. Security and Data Boundaries

- No network token required by runtime.
- Snippet content read from local pet files only.
- Local metadata does not store external credentials.
- Recommended permissions:
  - directory `700`
  - files `600`

## 9. Testing Strategy

### 9.1 Unit tests

- TOML parse and schema validation
- fuzzy search ranking
- `tag:<name>` behavior
- default action behavior
- recency ranking behavior (`last_used_at`)
- missing/invalid file handling

### 9.2 Integration tests

- startup load + render
- source `mtime` change -> reload
- Copy/Paste action correctness
- preference switch (`Copy` vs `Paste`)

### 9.3 Manual matrix

- macOS load/search/copy/paste
- Linux load/search/copy/paste
- offline behavior
- malformed source file behavior
- hotkey invocation on both platforms

## 10. Release and Operations

- Deliverables:
  - extension package/source
  - setup guide
  - troubleshooting guide
- Runtime indicators:
  - current source path
  - parse status
  - snippet count
  - last load time
- Recovery:
  - fix source path/format and trigger reload

## 11. Work Breakdown

1. Implement pet source parser and path preference.
2. Implement list/search/actions.
3. Add default action preference and recency ranking.
4. Add refresh logic and manual reload action.
5. Integrate Linux hotkeys/deeplinks.
6. Add tests and operator docs.

## 12. Risks and Mitigations

- Risk: Raycast/Vicinae API compatibility differences.  
  Mitigation: use core APIs and validate early on Linux.
- Risk: pet source format drift by version.  
  Mitigation: tolerant parser + strict validation + clear errors.
- Risk: parse cost with large snippet sets.  
  Mitigation: `mtime`-driven reload + in-memory index reuse.

## 13. Reference Mapping

Primary reference:

- `https://github.com/raycast/extensions/tree/b8c8fcd7ebd441a5452b396923f2a40e879565ba/extensions/two-factor-authentication-code-generator`

Adopted patterns:

- `src/index.tsx`: action panel structure + default Copy/Paste preference.
- `src/util/hooks.ts`: last-used metadata and ranking update.
- `package.json`: command metadata and preference schema style.

Deferred scope:

- `src/backup.tsx` and `src/restore.tsx`.

