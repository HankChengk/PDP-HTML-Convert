# 商详 HTML Product Description Generator

一个用于生成商详 HTML 并导出 Excel 的纯前端工具。

## 功能

- 按 EAN、输入语言生成单语言 Product description
- 支持中文 / 英文标题切换
- 支持自定义小标题、卖点列表、段落、属性表格
- 支持预设话术追加
- 支持保存本地模板（浏览器 localStorage）
- 支持导出 Excel：`EAN / Language / Product description`

## GitHub Pages 部署方式

### 方式一：Deploy from branch

1. 将本文件夹内容上传到 GitHub 仓库根目录。
2. 进入仓库 `Settings` → `Pages`。
3. `Build and deployment` 选择 `Deploy from a branch`。
4. Branch 选择 `main`，目录选择 `/root`。
5. 保存后等待 Pages 发布完成。

### 方式二：GitHub Actions

本仓库已包含 `.github/workflows/pages.yml`。如果你选择 GitHub Actions 发布：

1. 进入仓库 `Settings` → `Pages`。
2. `Build and deployment` 选择 `GitHub Actions`。
3. 推送到 `main` 分支后会自动部署。

## 注意

- 模板保存在浏览器本地 `localStorage`，不会自动同步到 GitHub。
- 如果更换电脑、浏览器或清理缓存，已保存模板可能丢失。
- 如需跨设备保存模板，建议后续增加“导入模板 / 导出模板”功能。
