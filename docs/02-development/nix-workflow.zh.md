# Nix 工作流

## 目标

通过 `flake.nix` 提供可复现的开发环境，统一支撑本仓库多个插件开发。

## Shell 提供能力

- Node.js 22
- Python 3 + Pillow（用于图标生成）
- `git`、`ripgrep`、`fd`、`jq`
- 自动把 `plugins/*/node_modules/.bin` 加入 PATH
- 便捷函数：
  - `plugin-dev <name>`
  - `plugin-build <name>`
  - `plugin-lint <name>`

## 常用命令

```bash
cd <repo-root>
nix develop
```

进入某个插件上下文：

```bash
nix develop .#pet-snippets
```

## 代理建议

若 `nix` 拉取输入超时，先设置代理：

```bash
export https_proxy=http://127.0.0.1:7897 http_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897
```

## 常见问题

- `nix flake show` 超时：
  - 先确认代理可用
  - 再执行 `nix flake show .`
- shell 中找不到 `ray`：
  - 先执行 `npm run bootstrap`
  - 确认 `plugins/<name>/node_modules` 已安装

