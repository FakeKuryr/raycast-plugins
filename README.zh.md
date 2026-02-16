# Raycast 插件 Monorepo

用于开发和发布多个 Raycast 兼容插件的统一仓库。

语言约定：
- 默认主文档：英文（`README.md`）
- 中文文档：`README.zh.md` 与 `docs/**/*.zh.md`

## 仓库结构

```text
.
├── docs/                    # 架构、开发、发布文档
├── plugins/                 # 各插件代码目录
│   └── pet-snippets/        # 当前插件
├── flake.nix                # 全仓 Nix 开发环境
└── package.json             # npm workspace 入口
```

## 快速开始

```bash
# 可选：网络代理（Nix/GitHub 拉取较慢时）
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897

cd <repo-root>
nix develop
npm run bootstrap
plugin-dev pet-snippets
```

## 工作区命令

- `npm run bootstrap`：安装所有插件依赖
- `npm run build`：构建所有实现了 `build` 的插件
- `npm run lint`：校验所有实现了 `lint` 的插件
- `npm run dev:pet-snippets`：开发单个插件

## 文档索引

- 英文：`docs/README.md`
- 中文：`docs/README.zh.md`

## 新建插件脚手架

```bash
./scripts/new-plugin.sh <plugin-name>
```

