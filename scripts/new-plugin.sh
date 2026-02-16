#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <plugin-name>"
  echo "Example: $0 gitlab-snippets"
  exit 1
fi

name="$1"
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin_dir="$repo_root/plugins/$name"
doc_dir="$repo_root/docs/03-plugins/$name"

if [[ -e "$plugin_dir" || -e "$doc_dir" ]]; then
  echo "Plugin or docs already exist: $name"
  exit 1
fi

mkdir -p "$plugin_dir/src" "$plugin_dir/assets" "$doc_dir"

cat >"$plugin_dir/README.md" <<EOF
# $name

Plugin source directory: \`plugins/$name\`

Language policy:
- Default docs: English
- Chinese docs: \`README.zh.md\`
EOF

cat >"$plugin_dir/README.zh.md" <<EOF
# $name

插件代码目录：\`plugins/$name\`

语言约定：
- 默认文档：英文
- 中文文档：\`README.zh.md\`
EOF

cat >"$plugin_dir/CHANGELOG.md" <<EOF
# Changelog

## [Unreleased]

- Initial scaffold
EOF

cat >"$plugin_dir/CHANGELOG.zh.md" <<EOF
# 变更日志

## [Unreleased]

- 初始化脚手架
EOF

cat >"$doc_dir/README.md" <<EOF
# $name Docs

- Requirements: \`docs/03-plugins/$name/requirements.md\`
- Implementation: \`docs/03-plugins/$name/implementation.md\`
- Chinese docs: \`docs/03-plugins/$name/README.zh.md\`
EOF

cat >"$doc_dir/README.zh.md" <<EOF
# $name 文档

- 需求文档：\`docs/03-plugins/$name/requirements.md\`
- 实现文档：\`docs/03-plugins/$name/implementation.md\`
- 中文文档：\`docs/03-plugins/$name/README.zh.md\`
EOF

cat >"$doc_dir/requirements.md" <<EOF
# $name PRD

Version: \`v0.1\`
EOF

cat >"$doc_dir/requirements.zh.md" <<EOF
# $name 需求文档

版本：\`v0.1\`
EOF

cat >"$doc_dir/implementation.md" <<EOF
# $name TDD

Version: \`v0.1\`
EOF

cat >"$doc_dir/implementation.zh.md" <<EOF
# $name 实现文档

版本：\`v0.1\`
EOF

echo "Scaffold created:"
echo "  $plugin_dir"
echo "  $doc_dir"
