# 仓库结构规范

## 目标

本仓库用于统一管理多个 Raycast 插件，确保：

- 每个插件可以独立开发、独立构建、独立发布。
- 文档按层级组织，后续扩展插件时结构清晰。
- Nix 与 npm workspace 等基础工具链统一在根目录维护。

## 目录约定

```text
.
├── docs/
│   ├── 01-overview/
│   ├── 02-development/
│   ├── 03-plugins/
│   └── 04-publishing/
├── plugins/
│   └── <plugin-name>/
│       ├── package.json
│       ├── src/
│       ├── assets/
│       ├── README.md
│       └── CHANGELOG.md
├── flake.nix
├── flake.lock
└── package.json
```

## 插件命名规范

- 插件目录：`plugins/<kebab-case-name>`
- `package.json` 中的 extension `name`：建议尽量与目录命名对应
- 每个插件目录应包含：
  - `README.md`
  - `CHANGELOG.md`
  - `package.json`
  - `src/`
  - `assets/`

## 文档归属规范

- 通用流程文档放在根目录 `docs/`。
- 插件专属文档放在 `docs/03-plugins/<plugin-name>/`。
- 插件代码目录中的文档应聚焦使用和开发说明，不承载大型流程规范。

