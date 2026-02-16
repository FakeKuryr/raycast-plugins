# 开发约定

## 分支与 PR 约定

- 一个功能对应一个分支。
- PR 标题建议带插件名（例如：`pet-snippets: add tag quick filter`）。

## 代码约定

- 插件代码放在 `plugins/<name>/src`。
- 插件资源放在 `plugins/<name>/assets`。
- 插件本地脚本放在 `plugins/<name>/scripts`。

## 文档约定

- 默认主文档语言为英文（`*.md`）。
- 中文文档以并行文件形式提供（`*.zh.md`）。
- 通用文档放在根目录 `docs/`。
- 插件文档放在 `docs/03-plugins/<name>/`。
- 插件 README 保持简洁，聚焦使用与开发操作。

## 验证约定

合并前至少执行：

- `npm run lint`
- `npm run build`

