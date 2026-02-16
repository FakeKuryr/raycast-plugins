#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 plugin-name [repo-root]" >&2
  exit 1
fi

plugin_name="$1"
repo_root="${2:-$(pwd)}"

if [[ ! -f "$repo_root/package.json" ]]; then
  echo "[ERROR] package.json not found in repo root: $repo_root" >&2
  exit 1
fi

if [[ ! -d "$repo_root/plugins/$plugin_name" ]]; then
  echo "[ERROR] plugin directory not found: $repo_root/plugins/$plugin_name" >&2
  exit 1
fi

cd "$repo_root"

echo "[1/2] lint plugin: $plugin_name"
npm run lint --workspace "plugins/$plugin_name" --if-present

echo "[2/2] build plugin: $plugin_name"
npm run build --workspace "plugins/$plugin_name" --if-present

echo "[OK] plugin validation passed: $plugin_name"
