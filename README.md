# exhibit-area · 电子书展示站

两本书的展示页：在线阅读、直接下载。站点自包含，全用相对路径，整包放进 GitHub Pages 也能用。

## 书架

| 书 | 文件 | 说明 |
| --- | --- | --- |
| 《资本主义现实主义》 | `files/资本主义现实主义：私人情绪与时代症候.epub` | EPUB 3，14 章，可重排 |
| | `files/资本主义现实主义：私人情绪与时代症候.pdf` | A5，71 页，带页码与目录 |
| 《荆棘与康乃馨》 | `files/The Thorn and the Carnation (Yahya Sinwar) (z-library.sk, 1lib.sk, z-lib.sk).epub` | 英文版，AI 翻译所用的材料 |
| | `files/荆棘与康乃馨·AI译本.epub` | AI 译本 EPUB，三十章 |
| | `files/荆棘与康乃馨·AI译本.pdf` | AI 译本 PDF，A5，367 页 |

《资本主义现实主义》的原版扫描件已删除，站内不再展示。

## 打开方式

- **本地**：双击 `启动网站.bat`，浏览器自动打开 `http://127.0.0.1:8766/`。关闭黑窗口即停止。
- **GitHub Pages**：Settings → Pages → Source 选 `main` 分支根目录。已放入 `.nojekyll`。

> 不建议直接双击 `index.html`：`file://` 下阅读器无法把样式注入章节 iframe，正文会顶到屏幕边缘。

## 目录结构

```
exhibit-area/
├─ index.html          书架（两本书）
├─ capitalism.html     《资本主义现实主义》展示页
├─ thorn.html          《荆棘与康乃馨》展示页（英文版 / 译本 EPUB / 译本 PDF）
├─ read.html           资本主义 · EPUB 在线阅读
├─ pdf.html            资本主义 · PDF 在线看
├─ thorn-read.html     荆棘 · 中译本在线阅读（可开关原文对照）
├─ thorn-read-en.html  荆棘 · 英文版在线阅读
├─ thorn-pdf.html      荆棘 · 译本 PDF 在线看
├─ assets/             style.css / app.js / cover.jpg
├─ files/              五份文件（在线阅读与下载共用）
├─ reader/             book.js / book_thorn.js / book_thorn_en.js（生成物）
├─ .nojekyll
└─ 启动网站.bat
```

## 关于体积

站点约 12 MB：五份文件共 9.9 MB（0.5 + 6 + 0.8 + 0.9 + 1.8），其余是页面与阅读器数据。

- 单文件都在 GitHub 的 100 MB 上限之内；以后若加大文件，可对 `files/*.pdf` 启用 Git LFS。
- `reader/*.js` 是生成物，书籍内容改动后重跑构建脚本即可更新。

## 重新生成

- 书稿：`../.tmp/epubwork/sinwar/` 下的 `build_sinwar.py`、`build_reader.py`（EPUB）、`build_docx.py`（DOCX 排版，供转 PDF）。
- 站点：同目录 `site_build.py`、`site_build2.py`、`site_thorn3.py`。
