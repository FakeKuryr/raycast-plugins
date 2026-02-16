# CrossSnippet 需求文档（仅本地）

版本：`v0.4`  
读者：产品、研发、测试  
项目代号：`CrossSnippet`

## 1. 背景与问题

- Raycast 呼出体验优秀，但 Linux 侧需要兼容运行环境。
- `pet` 已经是现有 snippet 数据源和管理工具。
- 目标是在 macOS 与 Linux 提供统一的搜索/复制/粘贴体验。
- 当前阶段明确不做内建同步，以降低复杂度并加快交付。

## 2. 目标与非目标

### 目标

- 使用 `pet` 作为唯一 snippet 内容来源。
- 在 macOS/Linux 上提供快速呼出、搜索、复制、粘贴能力。
- 使用同一套扩展代码运行在 Raycast（macOS）和 Vicinae（Linux）。
- 保证排序和动作行为可预测，适配键盘高频操作。

### 非目标（当前阶段）

- 扩展内同步流程（`pet sync`、Gist、GitLab、云同步）。
- 远端后端配置与同步观测。
- 团队 RBAC 和企业权限体系。
- 完整 IDE 插件生态集成。

## 3. 用户与核心场景

### 目标用户

- 同时使用 macOS 和 Linux 的开发/运维用户。

### 核心场景

- 全局快捷键呼出并即时搜索 snippet。
- 按 tag 过滤并快速执行 Copy/Paste。
- Enter 触发默认动作（`Copy` 或 `Paste`）。
- 高频项自动上浮排序。
- 日常使用不依赖网络。

## 4. 功能需求（MVP）

- `FR-01` snippet 内容仅从本地 `pet` 文件加载。
- `FR-02` 扩展不得执行同步或调用远端 snippet 后端。
- `FR-03` 统一入口：
  - macOS：Raycast 扩展
  - Linux：Vicinae 运行同一扩展
- `FR-04` 标题、内容、标签的模糊搜索。
- `FR-05` 动作：Copy、Paste、Show Raw、标签过滤。
- `FR-06` 呼出方式：
  - macOS 全局快捷键
  - Linux 绑定 `vicinae://toggle`
- `FR-07` 可配置默认动作（`Copy`/`Paste`）。
- `FR-08` 排序优先 `last_used_at`，其次标题。
- `FR-09` 本地源文件变化后自动刷新。
- `FR-10` 源文件缺失/异常时有明确提示且不崩溃。
- `FR-11` 新机器 15 分钟内可达可用状态。

## 5. 非功能需求

- `NFR-01` 1,000 条以内搜索首屏延迟 < 200ms。
- `NFR-02` 源文件变化后 2 秒内反映到 UI。
- `NFR-03` 离线可本地读写和搜索。
- `NFR-04` 运行时不依赖同步 token。
- `NFR-05` 兼容 Raycast（macOS）与 Vicinae（Linux）。

## 6. 依赖与约束

### 依赖

- `pet`
- Raycast（macOS）
- Vicinae（Linux）

### 约束

- Vicinae 对不同 API 的兼容程度可能不同。
- `pet` 源文件路径和结构可能随安装/版本变化。

## 7. 验收标准

- UI 展示与本地 `pet` 源内容一致。
- 正常流程不执行任何同步操作。
- 双平台全局快捷键呼出并可执行 Copy。
- 默认动作配置生效。
- 执行动作后最近使用项上浮。
- 源文件变化后 2 秒内反映到 UI。
- 新机器 15 分钟内可用。

## 8. 里程碑

1. `M1`（1-2 天）：pet 数据适配 + 路径模板。
2. `M2`（2-3 天）：共享扩展 MVP（搜索 + 复制/粘贴）。
3. `M3`（1-2 天）：默认动作 + 最近使用排序 + 刷新逻辑。
4. `M4`（1-2 天）：Linux 快捷键/deeplink 集成 + 文档测试收尾。

## 9. 参考实现启发

参考 Raycast 扩展  
`two-factor-authentication-code-generator`（commit `b8c8fcd7ebd441a5452b396923f2a40e879565ba`）：

- 动作顺序可配置（Copy/Paste 优先级）
- 基于最近使用元数据的稳定排序
- 键盘优先交互流程

