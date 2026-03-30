\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{bitmmodel}[2026/03/30 math modeling template]

\LoadClass[UTF8,a4paper,11pt]{ctexart}

% ===== 字体 =====
\RequirePackage{fontspec}
\setmainfont{Times New Roman}
\setsansfont{Times New Roman}
\setmonofont{Times New Roman}
\setCJKmainfont[AutoFakeBold=true]{SimSun}
\setCJKsansfont{SimSun}
\setCJKmonofont{SimSun}

% ===== 页面与基础排版 =====
\RequirePackage{geometry}
\geometry{left=2.5cm,right=2.5cm,top=2.5cm,bottom=2.5cm}

\RequirePackage{xcolor}
\RequirePackage{setspace}
\setstretch{1.20}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}

% ===== 字号语义化命令（避免直接使用 \zihao） =====
\newcommand{\TitleFont}{\fontsize{22pt}{30pt}\selectfont}         % 二号
\newcommand{\SectionFont}{\fontsize{16pt}{24pt}\selectfont}       % 三号
\newcommand{\SubsectionFont}{\fontsize{14pt}{21pt}\selectfont}    % 缩小后的三级标题
\newcommand{\SubsubsectionFont}{\fontsize{13pt}{20pt}\selectfont} % 四级标题
\newcommand{\ParagraphFont}{\fontsize{12pt}{18pt}\selectfont}     % 五级标题
\newcommand{\SubparagraphFont}{\fontsize{11pt}{16pt}\selectfont}  % 六级标题
\newcommand{\BodySmallFont}{\fontsize{12pt}{20pt}\selectfont}     % 小四
\newcommand{\HeaderFont}{\fontsize{10.5pt}{14pt}\selectfont}      % 五号

% ===== 标题格式 =====
\RequirePackage{titlesec}
\setcounter{secnumdepth}{5}
\titleformat{\section}{\bfseries\SectionFont}{\thesection.}{0.6em}{}
\titleformat{\subsection}{\bfseries\SubsectionFont}{\thesubsection}{0.6em}{}
\titleformat{\subsubsection}{\bfseries\SubsubsectionFont}{\thesubsubsection}{0.6em}{}
\titleformat{\paragraph}[runin]{\bfseries\ParagraphFont}{\theparagraph}{0.6em}{}
\titleformat{\subparagraph}[runin]{\bfseries\SubparagraphFont}{\thesubparagraph}{0.6em}{}
\titlespacing*{\section}{0pt}{1.2ex plus .5ex minus .2ex}{0.8ex}
\titlespacing*{\subsection}{0pt}{1.0ex plus .3ex minus .2ex}{0.6ex}
\titlespacing*{\subsubsection}{0pt}{0.8ex plus .3ex minus .2ex}{0.4ex}
\titlespacing*{\paragraph}{0pt}{0.6ex plus .2ex minus .1ex}{0.5em}
\titlespacing*{\subparagraph}{0pt}{0.5ex plus .2ex minus .1ex}{0.5em}

% ===== 图表支持 =====
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{caption}
\captionsetup{font=small,labelsep=quad}

% 图表引用快捷命令
\newcommand{\figref}[1]{图~\ref{#1}}
\newcommand{\tabref}[1]{表~\ref{#1}}

% ===== 页眉页脚（含细分割线） =====
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[C]{\HeaderFont 2026 年北京理工大学数学建模竞赛}
\fancyfoot[C]{\HeaderFont\thepage}
\setlength{\headheight}{14pt}
\renewcommand{\headrulewidth}{0.3pt}
\renewcommand{\footrulewidth}{0.3pt}

% 承诺书页样式：保留页眉/页脚线，但隐藏页码
\fancypagestyle{commitment}{%
  \fancyhf{}
  \fancyhead[C]{\HeaderFont 2026 年北京理工大学数学建模竞赛}
  \fancyfoot[C]{}
  \renewcommand{\headrulewidth}{0.3pt}
  \renewcommand{\footrulewidth}{0.3pt}
}

% ===== 参考文献 =====
\RequirePackage{url}
\RequirePackage[numbers,sort&compress]{natbib}
\bibliographystyle{gbt7714-numerical}
\newcommand{\ReferencesPage}[1][refs]{\clearpage\bibliography{#1}\clearpage}

% ===== 语义化结构命令 =====
\newcommand{\PaperTitle}[1]{%
  \begin{center}
    {\bfseries\TitleFont #1}
  \end{center}
}

\newcommand{\AbstractText}[1]{\par\noindent{\BodySmallFont\textbf{摘要：}#1}\par}
\newcommand{\KeywordsText}[1]{\par\noindent{\BodySmallFont\textbf{关键词：}#1}\par}

% ===== AI 使用情况报告模板命令（自动无缩进） =====
\newenvironment{AIReport}{%
  \clearpage
  \section{AI 使用情况报告}
  \begingroup
  \setlength{\parindent}{0pt}
}{%
  \endgroup
}

\newcommand{\AIFieldSep}{0.35em}
\newcommand{\AIToolSep}{0.80em}

\newcommand{\AIReportTool}[1]{\vspace{\AIToolSep}\subsection{#1}}
\newcommand{\AIUsePurpose}[1]{\par\noindent\textbf{具体使用目的和环节：}#1\par\vspace{\AIFieldSep}}
\newcommand{\AIKeyInteraction}[1]{\par\noindent\textbf{关键交互记录（重要提示词与回复）：}#1\par\vspace{\AIFieldSep}}
\newcommand{\AIAdoption}[1]{\par\noindent\textbf{采纳和人工修改情况：}#1\par\vspace{\AIFieldSep}}

% ===== 参赛承诺书页（一键渲染） =====
\newcommand{\CommitmentPage}[1][2026.3]{%
  \clearpage
  \begingroup
  \thispagestyle{commitment}
  \begin{center}
    {\bfseries\SectionFont 参赛承诺书}
  \end{center}

  \vspace{0.25em}

  {\normalsize
  \noindent 提交包含此承诺书的\textbf{pdf}文件，表明所有此文件的作者共同承诺：\par
  我们完全清楚，在竞赛开始后参赛队员不能以任何方式，包括电话、电子邮件、“贴吧”、QQ群、微信群等，与队外的任何人（包括指导教师）交流、讨论与赛题有关的问题；无论主动参与讨论还是被动接收讨论信息都是严重违反竞赛纪律的行为。\par
  \textbf{我们以中国大学生名誉和诚信郑重承诺，严格遵守竞赛章程和参赛规则，以保证竞赛的公正、公平性。如有违反竞赛章程和参赛规则的行为，我们将受到严肃处理。}\par
  我们授权北京理工大学数学建模竞赛组织方，可将我们的论文以任何形式进行公开展示（包括进行网上公示，在书籍、期刊和其他媒体进行正式或非正式发表等）。\par
  }

  \begin{flushright}
    {\normalsize #1}
  \end{flushright}

  \vspace{0.25em}

  \begin{center}
    {\bfseries\SectionFont AI 工具使用须知}
  \end{center}

  {\normalsize
  \noindent 在北京理工大学数学建模竞赛中，如果使用了人工智能（AI）工具，包括但不限于大语言模型、生成式 AI、代码辅助工具和智能数学软件，应在论文参考文献部分之后提供一份 AI 使用报告，报告的内容可以参考如下形式：\par
  \begin{itemize}
    \setlength{\itemsep}{0.1em}
    \setlength{\parsep}{0pt}
    \setlength{\topsep}{0.2em}
    \setlength{\partopsep}{0pt}
    \item 所用 AI 工具名称和版本
    \item 具体使用目的和环节
    \item 关键交互记录
    \item 采纳和人工修改情况
  \end{itemize}

  \noindent 提示：\par
  1、解决竞赛问题，不要求必须使用 AI 工具，未使用 AI 工具的参赛队，必须在报告中声明：“本参赛队未使用任何 AI 工具。”\par
  2、参赛队可以在竞赛期间使用 AI 工具，但应确保参赛作品的核心建模与分析必须由参赛队独立完成。\par
  3、使用 AI 工具生成的内容，应在正文相应位置进行标注；在参考文献中列出所用 AI 工具，格式如下：[编号] 工具名称，版本/型号，开发机构/公司，使用日期。（示例：[1] DeepSeek, DeepSeek-R1-0528, 深度求索（DeepSeek）, 2026-04-05）\par
  4、不符合上述要求的参赛作品，将被视为违反竞赛规则，取消其评奖资格。\par
  }
  \endgroup
  \clearpage
  \pagenumbering{arabic}
  \setcounter{page}{1}
}
