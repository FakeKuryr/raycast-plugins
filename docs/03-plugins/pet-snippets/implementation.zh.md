# CrossSnippet 技术实现文档（仅本地）

版本：`v0.4`  
目标：交付一个仅从本地 `pet` 读取 snippet 数据、可运行于 macOS + Linux 的 MVP。

## 1. 架构总览

- 数据源层：从本地 `pet` 文件读取 snippet 内容。
- UI 层：一套共享 Raycast 扩展代码。
- 运行时：
  - macOS：Raycast
  - Linux：Vicinae
- 呼出方式：
  - macOS 全局快捷键
  - Linux 绑定 `vicinae://toggle`
- 本地元数据：存储使用排序和偏好设置。

## 2. 关键设计决策

- `pet` 是唯一 snippet 内容来源。
- 不做扩展内同步（不执行 `pet sync`，不访问远端后端）。
- 范围聚焦搜索/复制/粘贴与键盘操作效率。
- 复用 Raycast 2FA 扩展中已验证的交互模式：
  - 默认动作顺序可配置
  - 最近使用排序

## 3. 文件结构

```text
~/.config/pet/
  snippets.toml               # pet 管理的真实数据源

~/.config/cross-snippet/
  state.json                  # 可选本地元数据
```

- `snippets.toml` 路径通过扩展偏好可配置。
- `state.json` 仅存储元数据（如 `last_used_at`）。

## 4. 数据模型约定

### 4.1 源模型（`pet`）

- `description`：展示标题
- `command`：snippet 内容
- `tag`：可选标签数组

### 4.2 运行时模型

- `id`：由 snippet 内容派生的稳定键
- `description`
- `command`
- `tag`
- `last_used_at`：本地元数据

### 4.3 搜索读模型

- 可搜索字段：`description + command + joined(tag)`
- 标题优先显示：`description`
- 副标题显示：标签 + 使用元信息

## 5. 数据加载与刷新

### 5.1 基础流程

- 命令启动时加载源文件。
- 解析 TOML 到运行时模型。
- 构建内存搜索索引。

### 5.2 刷新触发

- 命令激活期间每 2 秒轮询源文件 `mtime`。
- 提供手动 `Reload Snippets` 动作。

### 5.3 异常处理

- 文件缺失或解析失败：显示可操作的错误 toast/错误态。
- 单条记录异常：跳过该条，不影响整体可用性。

## 6. 扩展实现

### 6.1 命令

- `Search Snippets`（主命令）

### 6.2 主交互流程

1. 从偏好读取 pet 源文件路径。
2. 加载并解析 snippets。
3. 构建或更新内存索引。
4. 列表渲染并进行模糊过滤。
5. 动作：Copy、Paste、Show Raw、按 tag 过滤。
6. Copy/Paste 成功后更新 `last_used_at` 并重排列表。

### 6.3 参考交互模式

- 默认动作顺序可配置（Copy/Paste）。
- 排序优先最近使用，再按字典序。
- 动作面板按键盘优先布局。

### 6.4 查询语法

- 普通文本：全局模糊匹配
- `tag:<name>`：标签过滤

### 6.5 性能策略

- 基于 `mtime` 刷新，避免每次输入都重解析。
- 搜索输入防抖（30-50ms）。
- `last_used_at` 延迟写回。

## 7. 平台集成

### 7.1 macOS

- 在 Raycast 中安装扩展。
- 在 Raycast 偏好中绑定全局快捷键。

### 7.2 Linux

- 在 Vicinae 中安装扩展。
- 桌面快捷键绑定到 `vicinae://toggle`。
- 可选直达 `Search Snippets` deeplink。

## 8. 安全与数据边界

- 运行时不需要网络 token。
- snippet 内容仅从本地 pet 文件读取。
- 本地元数据不保存外部凭据。
- 建议权限：
  - 目录 `700`
  - 文件 `600`

## 9. 测试策略

### 9.1 单元测试

- TOML 解析与结构校验
- 模糊搜索排序
- `tag:<name>` 过滤
- 默认动作行为
- 最近使用排序（`last_used_at`）
- 缺失/异常文件处理

### 9.2 集成测试

- 启动加载与渲染
- 源文件 `mtime` 变化触发刷新
- Copy/Paste 行为正确性
- 偏好切换（Copy/Paste）

### 9.3 手工测试矩阵

- macOS 加载/搜索/复制/粘贴
- Linux 加载/搜索/复制/粘贴
- 离线行为
- 源文件异常行为
- 双平台快捷键呼出

## 10. 发布与运维

- 交付物：
  - 扩展源码/包
  - 安装配置说明
  - 故障排查文档
- 运行指标：
  - 当前源路径
  - 解析状态
  - snippet 数量
  - 最近加载时间
- 恢复方式：
  - 修复源路径或格式后触发重载

## 11. 任务拆解

1. 实现 pet 源解析与路径偏好。
2. 实现列表/搜索/动作。
3. 增加默认动作偏好与最近使用排序。
4. 增加刷新与手动重载动作。
5. 集成 Linux 快捷键/deeplink。
6. 补充测试与运维文档。

## 12. 风险与缓解

- 风险：Raycast 与 Vicinae API 兼容差异。  
  缓解：仅使用核心 API 并尽早在 Linux 验证。
- 风险：pet 源格式随版本变化。  
  缓解：容错解析 + 严格校验 + 清晰错误提示。
- 风险：大规模数据下解析成本上升。  
  缓解：基于 `mtime` 的增量刷新 + 内存索引复用。

## 13. 参考映射

主要参考：

- `https://github.com/raycast/extensions/tree/b8c8fcd7ebd441a5452b396923f2a40e879565ba/extensions/two-factor-authentication-code-generator`

采纳点：

- `src/index.tsx`：动作面板结构与默认 Copy/Paste 偏好。
- `src/util/hooks.ts`：最近使用元数据更新与排序。
- `package.json`：命令元数据与偏好 schema 风格。

暂缓范围：

- `src/backup.tsx`、`src/restore.tsx`。

