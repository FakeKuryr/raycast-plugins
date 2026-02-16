# AI 技能手册（插件开发）

本手册定义了可复用的 AI 任务模式，便于新会话快速进入状态。

## 当前机器可用的 Codex 系统技能

若运行环境中可用，可显式调用以下系统技能：

- `skill-creator`：创建或更新 Codex skill 包。
- `skill-installer`：安装 curated 或 GitHub 来源的 Codex skill。

这两个技能只用于“Codex skill 本身”的开发/安装；普通插件功能开发不需要调用。

## 仓库内本地 Skills

仓库已在 `skills/` 下提供可直接使用的独立 skill 目录：

- `skills/raycast-plugin-dev`
  - 通过 `$raycast-plugin-dev` 触发
  - 用于 Raycast 插件功能开发、调试、验证与发布准备
- `skills/docs-sync-bilingual`
  - 通过 `$docs-sync-bilingual` 触发
  - 用于英文主文档与中文翻译的同步维护与配对检查

## 远程安装仓库内 Skills

当仓库发布到 GitHub 后，可直接安装到 Codex：

```bash
python3 ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --repo <owner>/<repo> \
  --path skills/raycast-plugin-dev skills/docs-sync-bilingual \
  --ref main
```

也可使用 URL 形式逐个安装：

```bash
python3 ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --url https://github.com/<owner>/<repo>/tree/main/skills/raycast-plugin-dev
python3 ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --url https://github.com/<owner>/<repo>/tree/main/skills/docs-sync-bilingual
```

说明：

- 默认安装目录是 `~/.codex/skills`。
- 若仓库为私有，请配置 `GITHUB_TOKEN` 或 `GH_TOKEN`。
- 安装后重启 Codex，确保新 skill 被加载。

## 技能 1：插件功能交付

适用场景：在单个插件中实现功能。

提示词模板：

```text
按 docs/01-overview/conventions.md 规范执行。
在 plugins/<plugin-name> 中实现 <feature>。
执行 lint/build 并汇总变更文件。
```

期望输出：

- 改动仅限目标插件范围
- 行为变化时同步更新插件文档
- 附带验证命令与结果

## 技能 2：文档同步更新

适用场景：需求或行为发生变化。

提示词模板：

```text
更新 docs/03-plugins/<plugin>/requirements.md 和 implementation.md。
英文为主文档，同时维护 *.zh.md 中文版本。
```

期望输出：

- 英文与中文文档同步
- 不在英文主文档中混写中文

## 技能 3：Nix 与 Workspace 维护

适用场景：新增工具链、脚本或仓库级流程。

提示词模板：

```text
为 <goal> 更新 flake.nix 与根 package.json workspace scripts。
用 nix flake show 和 npm run lint/build 做验证。
```

期望输出：

- 根级工具链改动及验证结果
- 保证已有插件可继续运行

## 技能 4：新插件脚手架

适用场景：创建新插件。

提示词模板：

```text
使用 scripts/new-plugin.sh 创建 <plugin-name>。
再补一个可构建的最小 Raycast 扩展骨架。
```

期望输出：

- `plugins/<plugin-name>/...` 插件目录
- `docs/03-plugins/<plugin-name>/...` 文档目录（中英文）
- 新插件 lint/build 通过

## 技能 5：发布准备

适用场景：提交 Raycast Store 之前。

提示词模板：

```text
为 plugins/<plugin-name> 做发布前准备。
执行 lint/build，检查 package 元数据并列出阻塞项。
```

期望输出：

- 元数据检查（`author`、`categories`、commands、icon）
- 发布命令检查清单
- 风险项列表（如有）

## 会话恢复最短路径

新会话优先读取：

1. `docs/01-overview/session-handoff.md`
2. `docs/01-overview/conventions.md`
3. `docs/03-plugins/<plugin-name>/` 下目标插件文档

## 新会话启动提示词（可直接复制）

```text
先读取 docs/01-overview/session-handoff.md，再读取 docs/01-overview/conventions.md。
除非我另有说明，只在 plugins/pet-snippets 范围内工作。
当前约束：pet 是唯一数据源；sync 暂不在范围内。
编码前先列实现步骤；编码后执行 lint/build，并附带变更文件与行号。
```
