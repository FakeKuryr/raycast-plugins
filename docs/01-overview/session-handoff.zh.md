# 会话交接文档（AI 上下文回溯）

最后更新时间：`2026-02-16`

本文件用于新会话快速恢复项目上下文。

## 1. 当前项目状态

- 仓库已改为多插件 monorepo。
- 当前主插件：`plugins/pet-snippets`。
- 文档策略：
  - 英文为默认主文档（`*.md`）
  - 中文为并行翻译（`*.zh.md`）
- 根目录已配置 Nix 开发环境。

## 2. 仓库结构快照

```text
.
├── docs/
│   ├── 01-overview/
│   ├── 02-development/
│   ├── 03-plugins/
│   └── 04-publishing/
├── plugins/
│   └── pet-snippets/
├── scripts/
│   └── new-plugin.sh
├── flake.nix
├── flake.lock
└── package.json（npm workspaces）
```

## 3. pet-snippets 当前能力

已实现：

- 从本地 `pet` 文件读取 snippet（仅本地模式）
- 模糊搜索 + `tag:<name>` 过滤
- Copy/Paste 与默认动作配置
- 基于 `last_used_at` 的最近使用排序
- 源文件变化自动刷新
- 自定义图标与图标生成脚本

已验证：

- `npm run lint`（workspace）
- `npm run build`（workspace）
- `nix flake show`（必要时配代理）

## 4. 默认不应反复讨论的决策

- 当前阶段不做同步（`pet sync` 明确不在范围内）。
- `pet` 是唯一 snippet 内容来源。
- 后续多插件优先采用 monorepo 管理。
- 所有文档要求“英文主文档 + 中文并行文档”。

## 5. 下次会话快速开始

```bash
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897
cd <repo-root>
nix develop
npm run bootstrap
npm run dev:pet-snippets
```

## 6. 新会话可直接使用的 AI 提示词

1. “先读取 `docs/01-overview/session-handoff.md`，只继续未完成事项。”  
2. “按 `docs/01-overview/conventions.md` 规范，在 `plugins/pet-snippets` 实现功能 X。”  
3. “先从 `docs/03-plugins/pet-snippets/README.md` 总结当前状态，再执行改动 Y。”

## 7. 建议后续待办

- 增加按插件变更触发的 CI matrix
- 增加统一发布脚本 `scripts/publish-plugin.sh`
- 增加一个可复用的 Raycast 最小插件模板
- 规划并接入更多插件到 `plugins/`

