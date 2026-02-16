# 开发快速开始

## 1. 前置准备

- 安装 Nix（推荐）
- macOS 安装 Raycast
- 可选：配置代理（GitHub/Nix 下载慢时）

## 2. 进入开发环境

```bash
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897
cd <repo-root>
nix develop
```

## 3. 安装依赖

```bash
npm run bootstrap
```

## 4. 开发单个插件

```bash
plugin-dev pet-snippets
```

等价 workspace 命令：

```bash
npm run dev:pet-snippets
```

## 5. 质量检查

```bash
npm run lint
npm run build
```

## 6. 常用命令

- 只构建一个插件：`npm run build:pet-snippets`
- 只校验一个插件：`npm run lint:pet-snippets`
- 新建插件脚手架：`./scripts/new-plugin.sh <plugin-name>`

