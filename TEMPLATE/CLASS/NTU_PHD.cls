% =============================================================================
% NTU_PHD Class for PhD Thesis
% Copyright 2021 Ammar Kamoona <ammarkamoona.2012@gmail.com>
% Modified by Maricar Rabonza 2023
% Modified by Shuaiwen Cui 2025 <shuaiwencui@gmail.com>
% Licensed under the GNU GPL v3.0 or later. See http://www.gnu.org/licenses/gpl.html
% =============================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{NTU_PHD}[2021/01/16 v0.1 PhD Thesis Class]

% =============================================================================
% Document Class and Geometry Settings
% =============================================================================

\LoadClass[12pt,a4paper,onecolumn,twoside,openright]{report}

% Page margins (use showframe to debug)
\RequirePackage[left=2.7cm,right=2.7cm,top=3cm,bottom=3cm,bindingoffset=1cm]{geometry}

% =============================================================================
% Font Settings (XeTeX preferred)
% =============================================================================

\RequirePackage{ifxetex}
\makeatletter
\usepackage{textcomp}  % For bullet symbols and text symbols

\ifxetex
    \usepackage[no-math]{fontspec}
    \setmainfont{TeX Gyre Termes}
    \setsansfont{TeX Gyre Heros}
    \setmonofont{TeX Gyre Cursor}
\else
    \ClassWarning{NTU_PHD}{Use XeTeX for better font support.}
    \usepackage[T1]{fontenc}
    \usepackage{qtxmath}
    \usepackage{tgtermes}
    \usepackage{tgheros}
    % \usepackage{tgcursor}
\fi
\makeatother

% =============================================================================
% Header and Footer Style
% =============================================================================

\RequirePackage{fancyhdr}
\makeatletter
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\chaptermark}[1]{\markboth{\thechapter.\ #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\ #1}{}}
\fancyhead[LE]{\footnotesize\textsc{\leftmark}}
\fancyhead[RO]{\footnotesize\textsc{\rightmark}}
\fancyfoot[LE,RO]{\thepage}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}

\fancypagestyle{plain}{
    \fancyhead{}
    \renewcommand{\headrulewidth}{0pt}
}
\makeatother

% =============================================================================
% Title Page Setup
% =============================================================================

\RequirePackage{titling}
\makeatletter

% Custom frontmatter fields
\newcommand{\affiliation}[1]{\def \@affiliation {#1}}
\newcommand{\affilogo}[1]{\def \@affilogo {#1}}
\newcommand{\affiliations}[2]{\def \@firstaffiliation {#1} \def \@secondaffiliation {#2}}
\newcommand{\affilogos}[2]{\def \@firstaffilogo {#1} \def \@secondaffilogo {#2}}
\newcommand{\location}[1]{\def \@location {#1}}
\newcommand{\subtitle}[1]{\def \@subtitle {#1}}
\newcommand{\thesisDec}[1]{\def \@thesisDec {#1}}
\newcommand{\TypeOfDocument}[1]{\def \@TypeOfDocument {#1}}

% Default values
\affiliation{}
\affilogo{}
\affiliations{}{}
\location{}
\subtitle{}
\thesisDec{}
\TypeOfDocument{}

% Title page formatting
\pretitle{%
    \vspace{-1.5cm}
    \begin{center}
        \includegraphics[scale=0.8,keepaspectratio]{\@affilogo}
    \end{center}
    \begin{center}
        \Huge
}
\posttitle{%
    \par\vskip 0.5em
    \ifx \@subtitle \empty
        \vskip 1em
    \else
        {\Large\@subtitle}
    \fi
    \end{center}
    \vskip 0.5em
}
\preauthor{%
    \begin{center}
        \large \lineskip 1em
        \begin{tabular}[t]{c}
}
\postauthor{%
        \end{tabular}
        \vskip 3em
        \@affiliation
    \end{center}
}
% Two-page cover:
% Page 1: logo, title in middle; bottom = name, affiliation (same font as p2), blank line, year.
% Page 2: title top-center; name mid-lower; gap; affiliation; gap; TypeOfDocument.
\renewcommand{\maketitle}{%
    \begin{titlepage}
        \vspace{-1.5cm}
        \begin{center}
            \includegraphics[scale=0.8,keepaspectratio]{\@affilogo}
        \end{center}
        \vfill
        \begin{center}
            \Huge \@title
        \end{center}
        \vfill
        \begin{center}
            \ifx \@subtitle \empty \else {\Large\@subtitle}\par\vskip 2em\fi
            {\Large \@affiliation}
            \par\vskip 3em
            {\Large \@date}
        \end{center}
        \vskip 2cm
    \end{titlepage}
    \newpage
    \begin{titlepage}
        \vskip 6cm
        \begin{center}
            {\Huge \@title\par}
        \end{center}
        \vskip 4cm
        \begin{center}
            {\Large \@subtitle\par}
        \end{center}
        \vskip 12em
        \begin{center}
            {\Large \@affiliation}
        \end{center}
        \vskip 3em
        \begin{center}
            \large \@TypeOfDocument
        \end{center}
        \vfill
        \begin{center}
            {\Large \@date}
        \end{center}
        \vskip 2cm
    \end{titlepage}
}
\makeatother

% =============================================================================
% Section Title Formatting
% =============================================================================

\RequirePackage{titlesec}
\makeatletter
\titleformat{\chapter}[display]
    {\normalfont\huge\bfseries}
    {\chaptertitlename\ \thechapter}
    {10pt}
    {\LARGE}[\vspace{2cm}\hrulefill]

\titleformat{\section}[block]
    {\normalfont\Large\bfseries}
    {\thesection}
    {15pt}
    {\Large}

\titleformat{\subsection}[block]
    {\normalfont\large\bfseries}
    {\thesubsection}
    {15pt}
    {\large}

\titlespacing{\subsection}{0pt}{12pt plus 4pt minus 2pt}{6pt plus 2pt minus 1pt}

\titleformat{\subsubsection}[block]
    {\normalfont\normalsize\bfseries}
    {\thesubsubsection}
    {15pt}
    {\normalsize}

\titlespacing{\subsubsection}{0pt}{10pt plus 3pt minus 2pt}{5pt plus 2pt minus 1pt}

\titleformat{\paragraph}[block]
    {\normalfont\normalsize\bfseries}
    {\paragraph}
    {15pt}
    {\normalsize}

\titleformat{\subparagraph}[block]
    {\normalfont\normalsize\bfseries}
    {\subparagraph}
    {15pt}
    {\normalsize}
\makeatother

% =============================================================================
% Paragraph indentation (body text)
% =============================================================================
% Default: every paragraph is first-line indented (\parindent from report class).
% indentfirst: also indent the first paragraph after \chapter, \section, \subsection,
% \subsubsection, etc. (standard LaTeX would leave that first paragraph flush left).
% Exceptions: use \noindent at the start of a paragraph when you need flush left
% (the abstract in \makefrontmatter already does this). Table body sets \parindent=0
% via \AtBeginEnvironment{table}{...} below.
\RequirePackage{indentfirst}

% =============================================================================
% Figure/Table Caption Formatting
% =============================================================================

\RequirePackage{caption}
\RequirePackage{etoolbox}
\makeatletter
\renewcommand{\captionlabelfont}{\normalsize\bfseries}
\renewcommand{\captiontextfont}{\small}
\setlength{\captionmargin}{1.3cm}
\DeclareCaptionFormat{tableleft}{\noindent\raggedright#1#2#3\par}
\captionsetup[table]{format=tableleft, singlelinecheck=false, justification=raggedright, width=\linewidth}
\AtBeginEnvironment{table}{\setlength{\parindent}{0pt}}
\makeatother

% =============================================================================
% Abstract, Declaration, Acknowledgements
% =============================================================================

\RequirePackage{abstract}
\makeatletter

\newcommand{\keywords}[1]{\def \@keywords {#1}}
\newcommand{\theabstract}[1]{\def \@theabstract {#1}}
\newcommand{\acknowledgements}[1]{\def \@acknowledgements {#1}}
\newcommand{\declaration}[1]{\def \@declaration {#1}}
\newcommand{\originality}[1]{\def \@originality {#1}}

% Initialize empty
\keywords{}
\theabstract{}
\declaration{}
\acknowledgements{}
\originality{}

% Include default files
\include{FRONTMATTERS/abstract}
\include{FRONTMATTERS/declaration}
\include{FRONTMATTERS/acknowledgements}
% \include{FRONTMATTERS/statement_originality.tex}

% Indentation for abstract block
\setlength{\absrightindent}{1cm}
\setlength{\absleftindent}{1cm}

% Define frontmatter block
\newcommand{\makefrontmatter}{
    \pagenumbering{roman}
    \maketitle
    \pagestyle{fancy}

    % Declaration
    \ifx \@declaration \@empty \relax \else
        \@declaration
    \fi

    % Acknowledgements
    \ifx \@acknowledgements \@empty \relax \else
        \chapter*{Acknowledgements}
        \@acknowledgements
    \fi

    % TOC
    \tableofcontents

    % Abstract and Keywords
    \ifx \@theabstract \@empty
        \ClassWarning{NTU_PHD}{The abstract is missing. Use \protect\theabstract{text}.}
    \else
        \cleardoublepage
        \begin{abstract}
            \setcounter{page}{3}
            \noindent \@theabstract
            \ifx \@keywords \@empty
                \ClassWarning{NTU_PHD}{Keywords are missing. Use \protect\keywords{words}.}
            \else
                \vspace{0.5cm}\par\noindent {\small\textbf{Keywords}: \@keywords}
            \fi
        \end{abstract}
    \fi
}
\makeatother

% =============================================================================
% Bibliography Section
% =============================================================================

\makeatletter
\newcommand{\makebibliography}[1]{
    \cleardoublepage
    \phantomsection
    \addcontentsline{toc}{chapter}{Bibliography}
    % \bibliographystyle{plainnat}
    % \bibliographystyle{agsm} % Alternative style
    \bibliographystyle{cbib}      % Custom style similar to plainnat
    \bibliography{#1}
}
\makeatother
