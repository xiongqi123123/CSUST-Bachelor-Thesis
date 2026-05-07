<p align="center">
  <img src="fig/csust/LOGO-Blue.png" alt="CSUST logo" height="96">
  &nbsp;&nbsp;
  <img src="fig/csust/CSUST-BLUE.png" alt="CSUST wordmark" height="104">
</p>

<h1 align="center">csust-latex-template</h1>

<p align="center">
  A LaTeX template for undergraduate graduation design and thesis documents at Changsha University of Science and Technology.
</p>

<p align="center">
  <a href="README.md"><img alt="中文文档" src="https://img.shields.io/badge/中文文档-README-0b4ea2?style=for-the-badge"></a>
  <a href="README_EN.md"><img alt="English README" src="https://img.shields.io/badge/English-Current-111827?style=for-the-badge"></a>
</p>

<p align="center">
  <a href="https://github.com/xiongqi123123/CSUST-Bachelor-Thesis/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/xiongqi123123/CSUST-Bachelor-Thesis?style=social"></a>
  <a href="https://github.com/xiongqi123123/CSUST-Bachelor-Thesis/network/members"><img alt="GitHub forks" src="https://img.shields.io/github/forks/xiongqi123123/CSUST-Bachelor-Thesis?style=social"></a>
  <img alt="LaTeX" src="https://img.shields.io/badge/LaTeX-XeLaTeX-008080?style=flat-square&logo=latex&logoColor=white">
  <img alt="CSUST" src="https://img.shields.io/badge/CSUST-undergraduate%20thesis-0b4ea2?style=flat-square">
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-green?style=flat-square"></a>
  <img alt="PRs welcome" src="https://img.shields.io/badge/PRs-welcome-brightgreen?style=flat-square">
</p>

> This project provides a LaTeX template for undergraduate graduation design and thesis documents at Changsha University of Science and Technology. Before final submission, always follow the latest requirements from your university, school, department, and advisor.

## Features

- Built on `ctexrep` and XeLaTeX for Chinese thesis typesetting.
- Includes a cover page, title page, declaration page, abstracts, table of contents, chapters, bibliography, acknowledgements, and appendix.
- Provides `csust-latex-template.cls`, so most writing work stays in `main.tex` and `sections/`.
- Uses `gbt7714` for bibliography formatting.
- Includes `.latexmkrc`, allowing one-command builds to `output/main.pdf`.
- Includes CSUST logo, wordmark, and header assets.

## Project Structure

```text
.
├── main.tex                     # Main thesis entry and metadata
├── csust-latex-template.cls      # Template class file
├── references.bib                # BibTeX bibliography database
├── sections/                     # Thesis content
│   ├── abstract.tex              # Chinese and English abstracts
│   ├── authorization.tex         # Declaration / authorization page
│   ├── chapter01.tex             # Chapter 1
│   ├── chapter02.tex             # Chapter 2
│   ├── chapter03.tex             # Chapter 3
│   ├── chapter04.tex             # Chapter 4
│   ├── chapter05.tex             # Chapter 5
│   ├── references.tex            # Bibliography entry
│   ├── acknowledgements.tex      # Acknowledgements
│   └── appendix.tex              # Appendix
├── fig/
│   └── csust/                    # CSUST logo and wordmark assets
└── .latexmkrc                    # latexmk build configuration
```

## Requirements

Install a recent TeX distribution:

- macOS: MacTeX
- Windows: TeX Live or MiKTeX
- Linux: TeX Live

Make sure the following commands are available:

```sh
xelatex --version
latexmk --version
```

This template uses `fontspec` and Chinese typesetting, so XeLaTeX is required. pdfLaTeX is not recommended.

## Quick Start

1. Clone or download this repository.

```sh
git clone https://github.com/xiongqi123123/CSUST-Bachelor-Thesis.git
cd CSUST-Bachelor-Thesis
```

If you downloaded a ZIP archive, open the extracted project directory instead.

2. Edit thesis metadata at the top of `main.tex`.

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

3. Build the PDF.

```sh
latexmk -xelatex main.tex
```

The generated PDF is written to:

```text
output/main.pdf
```

## Writing Workflow

Thesis content is split into files under `sections/`. In most cases, edit:

- `sections/abstract.tex`: Chinese and English abstracts and keywords.
- `sections/chapter01.tex` to `sections/chapter05.tex`: main chapters.
- `sections/acknowledgements.tex`: acknowledgements.
- `references.bib`: bibliography entries.

To enable the appendix, uncomment this line near the end of `main.tex`:

```tex
% \input{sections/appendix}
```

Change it to:

```tex
\input{sections/appendix}
```

## Bibliography

Add BibTeX entries to `references.bib`:

```bibtex
@article{example2026,
  title   = {Example Title},
  author  = {Author, A.},
  journal = {Example Journal},
  year    = {2026}
}
```

Cite references in the thesis:

```tex
This is a citation example \cite{example2026}.
```

When using `latexmk -xelatex main.tex`, bibliography processing is handled by the build configuration.

## Clean Build Files

```sh
latexmk -C main.tex
```

The `.latexmkrc` file writes regular build output to `output/`.

## FAQ

### Why XeLaTeX?

The template uses `fontspec`, Chinese fonts, and `ctex`. XeLaTeX handles these features more reliably for Chinese thesis documents.

### Why is my PDF not updated?

Make sure you run:

```sh
latexmk -xelatex main.tex
```

Then open `output/main.pdf`, not an older PDF in the project root.

### What if the logo or wordmark is missing?

Check the image settings in `main.tex`:

```tex
\wordmarkfile{csust/CSUST-BLUE.png}
\logofile{csust/LOGO-Blue.png}
```

The image files should exist under `fig/csust/`.

## Contributing

Issues and pull requests are welcome. Useful contributions include:

- Fixing formatting details.
- Adding school-specific or department-specific requirements.
- Improving documentation and examples.
- Adding automated build checks.

For formatting changes, please include screenshots of the compiled cover page or affected pages when possible.

## License

This project is fully open source under the [MIT License](LICENSE). You may freely use, copy, modify, merge, publish, and distribute this template, or build your own thesis project based on it.

## Disclaimer

This is not an official template published by Changsha University of Science and Technology. Always verify the final document against the latest requirements from your university, department, and advisor before submission.
