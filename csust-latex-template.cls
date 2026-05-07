\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{csust-latex-template}[2026/05/07 CSUST undergraduate thesis template]

\LoadClass[UTF8,zihao=-4,oneside,openany,fontset=fandol]{ctexrep}

\RequirePackage[a4paper,left=3.17cm,right=3.17cm,top=2.54cm,bottom=2.54cm,headheight=32pt,headsep=0.6cm]{geometry}
\RequirePackage{fontspec}
\RequirePackage{iftex}
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{titlesec}
\RequirePackage{fancyhdr}
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{array}
\RequirePackage{multirow}
\RequirePackage{colortbl}
\RequirePackage{amsmath,amssymb}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{enumitem}
\RequirePackage{xcolor}
\RequirePackage{url}
\RequirePackage{tikz}
\usetikzlibrary{arrows.meta,positioning}
\RequirePackage[sort&compress]{gbt7714}
\RequirePackage[hidelinks]{hyperref}

\graphicspath{{fig/}}

\IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{}
\IfFontExistsTF{Menlo}{\setmonofont{Menlo}}{}

\setstretch{1.5}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}

\ctexset{
  chapter = {
    name = {},
    number = \arabic{chapter},
    aftername = \quad,
    format = \centering\heiti\zihao{3},
    beforeskip = 0pt,
    afterskip = 24pt
  },
  section = {
    format = \heiti\zihao{4},
    beforeskip = 12pt,
    afterskip = 6pt
  },
  subsection = {
    format = \heiti\zihao{-4},
    beforeskip = 10pt,
    afterskip = 4pt
  },
  subsubsection = {
    format = \heiti\zihao{-4},
    beforeskip = 8pt,
    afterskip = 2pt
  }
}

\titleclass{\chapter}{straight}
\titleformat{\chapter}[block]
  {\centering\heiti\zihao{3}}
  {\thechapter}
  {1em}
  {}
\titlespacing*{\chapter}{0pt}{18pt}{24pt}

\captionsetup{font=small,labelsep=quad}
\renewcommand{\thefigure}{\thechapter-\arabic{figure}}
\renewcommand{\thetable}{\thechapter-\arabic{table}}
\numberwithin{equation}{chapter}

\setlist{nosep,leftmargin=2em}
\setlist[enumerate,1]{label=\arabic*.}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[C]{\small\nouppercase{\leftmark}}
\fancyfoot[C]{\thepage}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0pt}

\makeatletter
\newcommand{\thesistitle}[1]{\gdef\@thesistitle{#1}}
\newcommand{\englishtitle}[1]{\gdef\@englishtitle{#1}}
\newcommand{\school}[1]{\gdef\@school{#1}}
\newcommand{\college}[1]{\gdef\@college{#1}}
\newcommand{\major}[1]{\gdef\@major{#1}}
\newcommand{\classnum}[1]{\gdef\@classnum{#1}}
\newcommand{\studentname}[1]{\gdef\@studentname{#1}}
\newcommand{\studentid}[1]{\gdef\@studentid{#1}}
\newcommand{\advisor}[1]{\gdef\@advisor{#1}}
\newcommand{\advisortitle}[1]{\gdef\@advisortitle{#1}}
\newcommand{\completiondate}[1]{\gdef\@completiondate{#1}}
\newcommand{\thesisyear}[1]{\gdef\@thesisyear{#1}}
\newcommand{\logofile}[1]{\gdef\@logofile{#1}}
\newcommand{\wordmarkfile}[1]{\gdef\@wordmarkfile{#1}}
\newcommand{\headerlogofile}[1]{\gdef\@headerlogofile{#1}}

\thesistitle{毕业设计题目}
\englishtitle{English Title}
\school{长沙理工大学}
\college{学院名称}
\major{专业名称}
\classnum{班级}
\studentname{学生姓名}
\studentid{学号}
\advisor{指导教师}
\advisortitle{}
\completiondate{\the\year 年}
\thesisyear{\the\year 届}
\logofile{csust/LOGO-bw.png}
\wordmarkfile{csust/CSUST-clean.png}
\headerlogofile{csust/csust-page.png}

\newcommand{\coverline}[3][7.8cm]{%
  \noindent
  \makebox[3.0cm][s]{\heiti\bfseries #2}：\hspace{0.35cm}%
  \underline{\makebox[#1][c]{\songti\bfseries #3}}\par
}
\newcommand{\covertitleline}[1]{%
  \coverline{题目}{#1}
}

\newcommand{\makecover}{
  \begin{titlepage}
    \centering
    \thispagestyle{empty}
    \vspace*{0.2cm}
    \begin{minipage}{15.2cm}
      \centering
      \includegraphics[height=3.35cm]{\@logofile}\hspace{0.25cm}%
      \raisebox{-0.45cm}{\includegraphics[height=3.78cm]{\@wordmarkfile}}\par
      \vspace{-0.04cm}
      \makebox[\textwidth][c]{%
        {\bfseries\fontsize{14pt}{10pt}\selectfont CHANGSHA UNIVERSITY OF SCIENCE \& TECHNOLOGY}%
      }\par
    \end{minipage}
    \vspace{2.3cm}

    {\heiti\zihao{0}毕业设计（论文）\par}

    \vspace{2.2cm}
    \begin{minipage}{12.5cm}
      \heiti\zihao{3}
      \covertitleline{\@thesistitle}
      \vspace{1.25cm}
      \coverline{学生姓名}{\@studentname}
      \vspace{0.38cm}
      \coverline{学号}{\@studentid}
      \vspace{0.38cm}
      \coverline{班级}{\@classnum}
      \vspace{0.38cm}
      \coverline{专业}{\@major}
      \vspace{0.38cm}
      \coverline{指导教师}{\@advisor}
    \end{minipage}
    \vfill
    {\songti\zihao{3}\@completiondate\par}
  \end{titlepage}
}

\newcommand{\titlepageline}[3][5.4cm]{%
  \noindent
  \makebox[2.9cm][s]{\heiti\bfseries #2}：\hspace{0.35cm}%
  \underline{\makebox[#1][c]{\songti\bfseries #3}}\par
}

\newcommand{\makethesistitlepage}{
  \begin{titlepage}
    \thispagestyle{empty}
    \centering
    \vspace*{2.4cm}
    {\heiti\zihao{3}\@thesistitle\par}
    \vspace{4.8cm}
    \begin{minipage}{9.2cm}
      \heiti\zihao{4}
      \titlepageline{学生姓名}{\@studentname}
      \vspace{0.38cm}
      \titlepageline{学号}{\@studentid}
      \vspace{0.38cm}
      \titlepageline{班级}{\@classnum}
      \vspace{0.38cm}
      \titlepageline{所在学院}{\@college}
      \vspace{0.38cm}
      \titlepageline{指导教师}{\@advisor}
      \vspace{0.38cm}
      \titlepageline{完成日期}{\@completiondate}
    \end{minipage}
    \vfill
  \end{titlepage}
}

\fancypagestyle{csustfront}{%
  \fancyhf{}
  \fancyhead[L]{\includegraphics[height=0.82cm]{\@headerlogofile}}
  \fancyhead[R]{\zihao{5}\color{gray}\@thesistitle}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\footrulewidth}{0pt}
}

\fancypagestyle{csustbody}{%
  \fancyhf{}
  \fancyhead[L]{\includegraphics[height=0.82cm]{\@headerlogofile}}
  \fancyhead[R]{\zihao{5}\color{gray}\@thesistitle}
  \fancyfoot[C]{\zihao{5}第 \thepage 页 共 \pageref{LastMainPage} 页}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\footrulewidth}{0pt}
}

\newcommand{\csustfrontmatter}{%
  \fancypagestyle{plain}{%
    \fancyhf{}
    \fancyhead[L]{\includegraphics[height=0.82cm]{\@headerlogofile}}
    \fancyhead[R]{\zihao{5}\color{gray}\@thesistitle}
    \renewcommand{\headrulewidth}{0.4pt}
    \renewcommand{\footrulewidth}{0pt}
  }%
  \pagestyle{csustfront}
}

\newcommand{\csustmainmatter}{%
  \clearpage
  \pagenumbering{arabic}
  \setcounter{page}{1}
  \fancypagestyle{plain}{%
    \fancyhf{}
    \fancyhead[L]{\includegraphics[height=0.82cm]{\@headerlogofile}}
    \fancyhead[R]{\zihao{5}\color{gray}\@thesistitle}
    \fancyfoot[C]{\zihao{5}第 \thepage 页 共 \pageref{LastMainPage} 页}
    \renewcommand{\headrulewidth}{0.4pt}
    \renewcommand{\footrulewidth}{0pt}
  }%
  \pagestyle{csustbody}
}
\makeatother

\makeatletter
\newenvironment{cnabstract}{
  \clearpage
  \thispagestyle{csustfront}
  \begin{center}
    {\heiti\zihao{3}\@thesistitle\par}
    \vspace{1.0cm}
    {\heiti\zihao{3}摘\quad 要\par}
  \end{center}
  \vspace{0.8cm}
  \addcontentsline{toc}{chapter}{摘要}
}{\clearpage}

\newenvironment{enabstract}{
  \clearpage
  \thispagestyle{csustfront}
  \begin{center}
    {\bfseries\zihao{3}\@englishtitle\par}
    \vspace{1.0cm}
    {\bfseries\zihao{3}ABSTRACT\par}
  \end{center}
  \vspace{0.8cm}
  \addcontentsline{toc}{chapter}{Abstract}
}{\clearpage}

\newcommand{\cnkeywords}[1]{\par\vspace{1em}\noindent{\heiti 关键词：}#1}
\newcommand{\enkeywords}[1]{\par\vspace{1em}{\sloppy\noindent{\bfseries Keywords: }#1\par}}
\newcommand{\placeholder}[1]{\textcolor{gray}{#1}}
\makeatother

\endinput
