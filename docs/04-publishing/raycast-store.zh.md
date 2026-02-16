# Raycast Store 发布流程

## 适用范围

适用于 `plugins/*` 下任意计划发布到 Raycast Store 的插件。

## 发布前检查

在仓库根目录执行：

```bash
nix develop
npm run lint
npm run build
```

针对单插件（以 `pet-snippets` 为例）：

```bash
npm run lint:pet-snippets
npm run build:pet-snippets
```

并确认插件 `package.json` 至少包含：

- `name`、`title`、`description`、`icon`、`author`
- `categories`
- `commands`
- `@raycast/api` 依赖

## 发布命令

```bash
cd plugins/pet-snippets
npm run publish
```

说明：

- 命令会触发 Raycast 发布流程，并创建到 `raycast/extensions` 的 PR。
- PR 审核通过并合并后，用户可在 Raycast Store 直接安装。

## 注意事项

- `author` 必须与你的 Raycast handle 一致。
- 图标需满足 Raycast 要求（512x512）。
- public 仓库中不要提交 token/私钥等敏感信息。

