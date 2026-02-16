# 插件文档目录

这里存放各插件的需求、实现、运行和发布文档。

## 当前插件

- `pet-snippets`
  - 插件入口文档（英文）：`docs/03-plugins/pet-snippets/README.md`
  - 插件入口文档（中文）：`docs/03-plugins/pet-snippets/README.zh.md`
  - 需求文档（英文）：`docs/03-plugins/pet-snippets/requirements.md`
  - 需求文档（中文）：`docs/03-plugins/pet-snippets/requirements.zh.md`
  - 实现文档（英文）：`docs/03-plugins/pet-snippets/implementation.md`
  - 实现文档（中文）：`docs/03-plugins/pet-snippets/implementation.zh.md`

## 新插件文档要求

为每个插件建立目录：`docs/03-plugins/<plugin-name>/`，至少包含：

- `README.md`（英文主文档）
- `README.zh.md`
- `requirements.md`
- `requirements.zh.md`
- `implementation.md`
- `implementation.zh.md`

建议先执行：

```bash
./scripts/new-plugin.sh <plugin-name>
```

