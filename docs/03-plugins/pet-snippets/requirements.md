# CrossSnippet PRD (Local-Only)

Version: `v0.4`  
Audience: Product, Engineering, QA  
Project codename: `CrossSnippet`

## 1. Background and Problem

- Raycast has a strong launcher UX, but Linux usage requires a compatible runtime.
- `pet` is already used as the snippet source and CLI manager.
- We need one fast search/copy/paste experience on both macOS and Linux.
- This phase intentionally excludes built-in sync to keep scope and delivery risk low.

## 2. Goals and Non-goals

### Goals

- Use `pet` as the only snippet content source.
- Deliver quick launch, search, copy, and paste on macOS and Linux.
- Keep one extension codebase runnable in Raycast (macOS) and Vicinae (Linux).
- Preserve deterministic ranking and keyboard-first operation.

### Non-goals (Current Phase)

- Any extension-managed sync workflow (`pet sync`, Gist, GitLab, cloud sync).
- Remote backend configuration and sync observability.
- Team-level RBAC and enterprise permission systems.
- Full IDE plugin ecosystem integrations.

## 3. Users and Core Scenarios

### Target users

- Developers/operators using both macOS and Linux.

### Core scenarios

- Trigger global shortcut and search snippets instantly.
- Filter by tag and execute Copy/Paste quickly.
- Press Enter for configured default action (`Copy` or `Paste`).
- Frequently used snippets move to the top.
- No network dependency during normal use.

## 4. Functional Requirements (MVP)

- `FR-01` Load snippet content only from local `pet` snippet files.
- `FR-02` Do not execute sync operations or call remote snippet backends.
- `FR-03` Unified search entry:
  - macOS via Raycast extension
  - Linux via Vicinae using the same extension
- `FR-04` Fuzzy search across title, content, and tags.
- `FR-05` Actions: Copy, Paste, Show Raw, tag filtering.
- `FR-06` Invocation:
  - macOS global hotkey
  - Linux hotkey bound to `vicinae://toggle`
- `FR-07` Configurable default action (`Copy` or `Paste`).
- `FR-08` Sort by `last_used_at`, then by title.
- `FR-09` Auto-refresh on local source file changes.
- `FR-10` Clear errors for missing/invalid source files without crashing.
- `FR-11` New machine setup to usable state within 15 minutes.

## 5. Non-functional Requirements

- `NFR-01` Search first-result latency < 200ms for up to 1,000 snippets.
- `NFR-02` Source file changes reflected in UI within 2 seconds.
- `NFR-03` Local read/search works offline.
- `NFR-04` No sync token required at runtime.
- `NFR-05` Compatible with Raycast (macOS) and Vicinae-capable Linux desktops.

## 6. Dependencies and Constraints

### Dependencies

- `pet`
- Raycast (macOS)
- Vicinae (Linux)

### Constraints

- Vicinae API compatibility can differ by API surface.
- `pet` source path/schema may vary by installation/version.

## 7. Acceptance Criteria

- UI snippets exactly match local `pet` source content.
- No sync operation runs in normal extension flow.
- Global shortcut + Copy flow works on both platforms.
- Default action preference is respected.
- Recently used snippets rise in ranking after execution.
- Local source changes appear in UI within 2 seconds.
- New machine reaches usable state in <= 15 minutes.

## 8. Milestones

1. `M1` (1-2 days): pet adapter + path/config templates.
2. `M2` (2-3 days): shared extension MVP (search + copy/paste).
3. `M3` (1-2 days): default action + recency ranking + refresh logic.
4. `M4` (1-2 days): Linux hotkey/deeplink integration + final docs/tests.

## 9. Reference-inspired UX Requirements

Based on Raycast extension  
`two-factor-authentication-code-generator` at commit `b8c8fcd7ebd441a5452b396923f2a40e879565ba`:

- Configurable action ordering (`Copy` first or `Paste` first).
- Deterministic ranking by last-used metadata.
- Keyboard-first action flow.

