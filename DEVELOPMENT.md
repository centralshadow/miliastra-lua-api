# 开发指南

仓库地址：<https://github.com/centralshadow/miliastra-lua-api>

## 环境要求

- Node.js 18+ 与 npm
- VS Code `^1.103.0`
- Python 3.10+（用于重新生成 API 数据、LuaCATS 定义与 README）

## 项目结构

| 路径 | 说明 |
|---|---|
| `src/extension.ts` | 扩展入口：激活时把 `library/` 注入 `Lua.workspace.library`，并提供重启 Lua Server 命令 |
| `library/ugc_api.lua` | 自动生成的 LuaCATS/EmmyLua 定义文件（`---@meta`） |
| `data/api.json` | 从官方 Markdown 文档解析出的结构化 API 数据 |
| `scripts/parse_api.py` | 解析 `api.md`，生成 `data/api.json` |
| `scripts/gen_library.py` | 根据 `data/api.json` 生成 `library/ugc_api.lua` |
| `scripts/gen_readme.py` | 生成双语 `README.md` |
| `snippets/ugc.json` | Lua 代码片段 |
| `images/icon.png` | 扩展图标 |

## 构建与调试

```bash
npm install
npm run compile
```

在 VS Code 中打开项目后按 `F5` 启动扩展开发宿主窗口；打开任意包含 `.lua` 文件的工作区即可测试补全与悬浮文档。

打包扩展（需要可用的 `vsce`）：

```bash
npm run package
```

## 更新 API 定义

将官方文档保存为 Markdown 文件（例如 `api.md`），然后依次执行：

```bash
python scripts/parse_api.py path/to/api.md
python scripts/gen_library.py
python scripts/gen_readme.py
npm run compile
```

提交前请确认生成文件与 README 中的统计信息保持一致。

## 问题反馈

- Issues: <https://github.com/centralshadow/miliastra-lua-api/issues>
- License: [MIT](LICENSE)
