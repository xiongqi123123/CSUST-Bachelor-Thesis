<p align="center">
  <img src="fig/csust/LOGO-Blue.png" alt="长沙理工大学校徽" height="96">
  &nbsp;&nbsp;
  <img src="fig/csust/CSUST-BLUE.png" alt="长沙理工大学校名" height="104">
</p>

<h1 align="center">csust-latex-template</h1>

<p align="center">
  长沙理工大学本科生毕业设计（论文）LaTeX 模板
</p>

<p align="center">
  <a href="README.md"><img alt="中文文档" src="https://img.shields.io/badge/中文文档-当前-0b4ea2?style=for-the-badge"></a>
  <a href="README_EN.md"><img alt="English README" src="https://img.shields.io/badge/English-README-111827?style=for-the-badge"></a>
</p>

<p align="center">
  <a href="https://github.com/xiongqi123123/CSUST-Bachelor-Thesis/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/xiongqi123123/CSUST-Bachelor-Thesis?style=social"></a>
  <a href="https://github.com/xiongqi123123/CSUST-Bachelor-Thesis/network/members"><img alt="GitHub forks" src="https://img.shields.io/github/forks/xiongqi123123/CSUST-Bachelor-Thesis?style=social"></a>
  <img alt="LaTeX" src="https://img.shields.io/badge/LaTeX-XeLaTeX-008080?style=flat-square&logo=latex&logoColor=white">
  <img alt="CSUST" src="https://img.shields.io/badge/CSUST-本科毕业设计论文-0b4ea2?style=flat-square">
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-green?style=flat-square"></a>
  <img alt="PRs welcome" src="https://img.shields.io/badge/PRs-welcome-brightgreen?style=flat-square">
</p>

> 本项目是面向长沙理工大学本科生毕业设计（论文）的 LaTeX 模板。实际提交前，请以学校、学院、指导老师发布的最新格式要求为准。

## 特性

- 使用 `ctexrep` 和 XeLaTeX，支持中文论文排版。
- 内置封面、题名页、诚信声明、摘要、目录、正文、参考文献、致谢和附录结构。
- 封装 `csust-latex-template.cls`，正文写作主要集中在 `main.tex` 和 `sections/`。
- 使用 `gbt7714` 管理参考文献，适合中文本科论文常见引用格式。
- 提供 `.latexmkrc`，一条命令即可编译到 `output/main.pdf`。
- 已包含长沙理工大学校徽、校名和页眉资源。

## 目录结构

```text
.
├── main.tex                     # 论文入口，填写基本信息并组织章节
├── csust-latex-template.cls      # 模板类文件
├── references.bib                # BibTeX 参考文献数据库
├── sections/                     # 正文内容
│   ├── abstract.tex              # 中英文摘要
│   ├── authorization.tex         # 诚信声明/授权页
│   ├── chapter01.tex             # 第 1 章
│   ├── chapter02.tex             # 第 2 章
│   ├── chapter03.tex             # 第 3 章
│   ├── chapter04.tex             # 第 4 章
│   ├── chapter05.tex             # 第 5 章
│   ├── references.tex            # 参考文献入口
│   ├── acknowledgements.tex      # 致谢
│   └── appendix.tex              # 附录
├── fig/
│   └── csust/                    # 校徽、校名、页眉图片
└── .latexmkrc                    # latexmk 编译配置
```

## 环境要求

推荐安装以下任一 TeX 发行版：

- macOS：MacTeX
- Windows：TeX Live 或 MiKTeX
- Linux：TeX Live

确认命令行中可以使用：

```sh
xelatex --version
latexmk --version
```

本模板依赖 `fontspec` 和中文排版能力，请使用 XeLaTeX，不建议使用 pdfLaTeX。

## 快速开始

1. 克隆或下载本项目。

```sh
git clone https://github.com/xiongqi123123/CSUST-Bachelor-Thesis.git
cd CSUST-Bachelor-Thesis
```

如果你是直接下载压缩包，进入解压后的项目目录即可。

2. 修改 `main.tex` 顶部的论文信息。

```tex
\thesistitle{论文中文题目}
\englishtitle{English Title of the Thesis}
\school{长沙理工大学}
\college{学院名称}
\major{专业名称}
\classnum{班级}
\studentname{姓名}
\studentid{你的学号}
\advisor{指导教师}
\completiondate{20xx 年 x 月}
\thesisyear{20xx 届}
```

3. 编译论文。

```sh
latexmk -xelatex main.tex
```

编译结果位于：

```text
output/main.pdf
```

## 写作方式

正文内容按章节拆分在 `sections/` 中。一般情况下，你只需要修改这些文件：

- `sections/abstract.tex`：填写中文摘要、英文摘要和关键词。
- `sections/chapter01.tex` 至 `sections/chapter05.tex`：撰写正文。
- `sections/acknowledgements.tex`：填写致谢。
- `references.bib`：维护参考文献。

如果需要启用附录，取消 `main.tex` 末尾这一行的注释：

```tex
% \input{sections/appendix}
```

改为：

```tex
\input{sections/appendix}
```

## 参考文献

在 `references.bib` 中添加 BibTeX 条目：

```bibtex
@article{example2026,
  title   = {Example Title},
  author  = {Author, A.},
  journal = {Example Journal},
  year    = {2026}
}
```

在正文中引用：

```tex
这是一个参考文献引用示例 \cite{example2026}。
```

使用 `latexmk -xelatex main.tex` 编译时，参考文献会按配置自动处理。

## 清理编译文件

```sh
latexmk -C main.tex
```

由于 `.latexmkrc` 将输出目录设置为 `output/`，常规编译产物会集中保存在该目录下。

## 常见问题

### 为什么必须使用 XeLaTeX？

模板使用了 `fontspec`、中文字体和 `ctex` 相关能力，XeLaTeX 对中文论文更稳定。pdfLaTeX 通常无法正确处理这些配置。

### 为什么 PDF 没有更新？

先确认你运行的是：

```sh
latexmk -xelatex main.tex
```

然后打开 `output/main.pdf`，不要误打开旧的根目录 PDF。

### 校徽或校名不显示怎么办？

检查 `main.tex` 中的图片设置是否存在：

```tex
\wordmarkfile{csust/CSUST-BLUE.png}
\logofile{csust/LOGO-Blue.png}
```

图片文件应位于 `fig/csust/`。

## 贡献

欢迎提交 Issue 和 Pull Request，包括：

- 修正格式细节。
- 补充学院差异化要求。
- 改进 README 和示例内容。
- 增加自动化编译检查。

提交格式相关修改时，建议附上编译后的首页或关键页面截图，便于核对视觉效果。

## 开源协议

本项目采用 [MIT License](LICENSE) 完全开源。你可以自由使用、复制、修改、合并、发布和分发本模板，也可以基于本模板创建自己的论文项目。

## 免责声明

本模板为学习和写作便利而整理，不代表长沙理工大学官方发布版本。论文提交前请务必与学院模板、教务要求和指导老师意见核对。
