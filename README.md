# 北京理工大学数学建模竞赛论文模板

本仓库提供北京理工大学数学建模竞赛论文的 LaTeX 模板，基于官方 docx 模板制作。

## 文件结构

```text
├── bitmmodel.cls          # LaTeX 文档类文件（核心样式定义）
├── main.tex              # 主文档入口
├── refs.bib              # 参考文献数据库
├── sections/             # 章节文件目录
│   ├── ai_report.tex     # AI 使用情况报告
│   └── appendix.tex      # 附录
├── 2026年北京理工大学数学建模竞赛论文模板.docx  # 官方参考模板
└── main.pdf              # 编译后的 PDF 示例
```

## 编译方式

使用 XeLaTeX 编译（推荐）：

```bash
xelatex main.tex
```

或使用完整编译流程（包含bibtex引用）：

```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

## 模板核心功能

### 1. 文档类加载

```latex
\documentclass{bitmmodel}
```

### 2. 论文标题

```latex
\PaperTitle{你的论文标题}
```

### 3. 摘要与关键词

```latex
\AbstractText{此处填写摘要内容...}
\KeywordsText{关键词1, 关键词2, 关键词3}
```

### 4. 章节结构

```latex
\section{问题背景}
\section{问题分析}
\section{模型假设}
\section{模型构建与求解}
\section{模型结果分析}
\section{总结}
```

### 5. 图表引用

```latex
% 插入图片
\begin{figure}[htbp]
    \centering
    \includegraphics[width=0.8\textwidth]{your_image.png}
    \caption{图片标题}
    \label{fig:your-label}
\end{figure}

% 引用图片
\figref{fig:your-label}

% 插入表格
\begin{table}[htbp]
    \centering
    \caption{表格标题}
    \label{tab:your-label}
    \begin{tabular}{ccc}
        \toprule
        列1 & 列2 & 列3 \\
        \midrule
        内容 & 内容 & 内容 \\
        \bottomrule
    \end{tabular}
\end{table}

% 引用表格
\tabref{tab:your-label}
```

### 6. 参考文献

在 `refs.bib` 中添加文献条目：

```bibtex
@article{your-key,
  author   = {作者},
  title    = {标题},
  journal  = {期刊名},
  year     = {2026},
}
```

在正文中引用：

```latex
~\citep{your-key}  % 引用
~\citep{your-key1,your-key2}  % 多条引用
```

参考文献页会自动生成在正文章节之后。

### 7. AI 使用情况报告

编辑 `sections/ai_report.tex`，使用以下命令：

```latex
\begin{AIReport}

\AIReportTool{工具名称}
\AIUsePurpose{具体使用目的和环节}
\AIKeyInteraction{关键交互记录}
\AIAdoption{采纳和人工修改情况}

\end{AIReport}
```

### 8. 附录

编辑 `sections/appendix.tex`，在 `\appendix` 之后添加附录内容：

```latex
\appendix
\section{附录}
\subsection{主要程序代码}
% 代码内容
```

## 语义化命令

| 命令 | 功能 |
| ------------------------ | ------------ |
| `\PaperTitle{标题}` | 设置论文标题 |
| `\AbstractText{内容}` | 摘要正文 |
| `\KeywordsText{关键词}` | 关键词 |
| `\figref{fig:标签}` | 图片引用 |
| `\tabref{tab:标签}` | 表格引用 |
| `\CommitmentPage` | 参赛承诺书页 |
| `\ReferencesPage[bib文件]` | 参考文献页 |

## 样式说明

- **页面尺寸**：A4
- **边距**：上下左右各 2.5cm
- **正文字号**：小四（12pt），行距 1.2 倍
- **中文字体**：宋体
- **英文字体**：Times New Roman
- **标题字号**：二号（22pt）标题、三号（16pt）章节、四号（14pt）小节
- **页眉**：2026 年北京理工大学数学建模竞赛
- **页脚**：页码

## 注意事项

1. 红色占位符 `\placeholder{...}` 需要替换为实际内容
2. 提交前请删除所有 `\placeholder` 命令
3. 确保 PDF 文件包含参赛承诺书页
4. 使用 AI 工具必须在 AI 使用情况报告中声明

## 依赖环境

- XeLaTeX 编译引擎
- ctexart 文档类
- fontspec 字体包
- geometry 页面布局
- fancyhdr 页眉页脚
- booktabs 三线表
- natbib 参考文献

推荐使用 TeX Live 2023+ 或 MiKTeX 最新版。
