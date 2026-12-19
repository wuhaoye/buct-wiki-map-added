# Buct Wiki

## 简介
Buct Wiki是一个由北京化工大学（Beijing University of Chemistry Technology）学生网络中心（SNC, Student Network Center）社团成员自主维护的百科网站。

## Windows 本地开发

在仓库根目录使用 PowerShell。首次安装需要 Git、uv 和网络连接。
脚本通过 nodeenv 将 Node.js 24.21.0 和 pnpm 10.33.0 安装到项目的
`.venv`，按锁文件安装依赖，不会更改全局 Node.js。

```powershell
.\local.cmd setup
.\local.cmd content:clone
.\local.cmd dev
```

只开发网站框架时可以跳过 `content:clone`。该命令仅用于首次克隆正文，
已有正文时直接运行 `.\local.cmd dev`。按 Ctrl+C 停止服务。
需要更新正文时先检查并保存正文仓库的修改，再执行
`git -C src/content/docs/content pull --ff-only`。

```powershell
.\local.cmd build
.\local.cmd preview
```

已配好 Node.js 和 pnpm 的环境也可以直接运行 `pnpm install --frozen-lockfile`、
`pnpm content:clone`、`pnpm dev` 和 `pnpm build`。

本地启动和构建从正文 Git 历史生成编辑者和修改日期，不需要 GitHub Token。
没有正文仓库时生成空元数据。需要 GitHub 头像时先克隆正文，复制
`.env.example` 为 `.env` 并填写 `GITHUB_TOKEN`，运行 `pnpm dev:cloudflare`。
开发模式跳过阅读量和反馈写入，静态预览也不提供 Cloudflare Functions。

**部署注意** `pnpm build:cloudflare` 会重新拉取并替换正文目录，仅在
可丢弃的构建环境使用，避免覆盖未提交的正文。

# 文档规范

## MarkDown规范

文档遵循 [GitHub Flavored Markdown（GFM）](https://github.github.com/gfm/) 标准。

图片或其他资源请放置在当前文档同级目录的`assets/{{ 当前文档名 }}/`中，文件名需要有明确含义，例如

```text
校园生活/
├── 食堂.mdx
├── 宿舍.mdx
└── assets/
    ├── 食堂/
    │   ├── 食堂入口.jpg
    │   └── 菜单.png
    └── 宿舍/
        └── 宿舍环境.jpg
```

## FrontMatter规范

Frontmatter 位于文档开头的两行 `---` 之间，使用 YAML 语法。

| 字段 | 含义 | 值类型   | 是否必填 | 默认值 |
| --- | --- |-------| - | -- |
| `title` | 页面标题 | 字符串   | 是 | 无 |
| `description` | 页面内容的简短描述 | 字符串   | 否 | 无 |
| `template` | 页面布局 | 枚举字符串 | 否 | `doc` |
| `type` | 信息类型；非一般信息会在标题前显示对应标签 | 枚举字符串 | 否 | `general` |
| `tags` | 用于分类和检索页面的标签 | 无序列表  | 否 | 无 |
| `feedback` | 是否显示内容反馈入口 | 布尔值   | 否 | `true` |

### `template` 页面布局

| 值 | 含义 |
| --- | --- |
| `doc` | 标准文档页面，显示侧边栏 |
| `splash` | 宽屏页面，不显示侧边栏 |

### `type` 信息类型

| 值 | 含义 |
| --- | --- |
| `general` | 公开信息或一般信息 |
| `official` | 官方发布或可由官方来源确认的信息 |
| `experience` | 投稿者的个人经验或主观建议 |



示例：

```yaml
---
title: 学校官网
description: 北京化工大学学校官方网站汇总
type: official
tags:
  - 官网
  - 办事大厅
  - 教务系统
---
```
