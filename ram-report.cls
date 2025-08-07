% ram-report.cls
% --------------
% LaTeX Class to generate reports for the RaM group at the University of Twente.
%
% History
% - 2024-06-xx Adapted by Jan Broenink
%		More simplifications: towards one cls file, so without template-settings.tex files
% - 2022-06-xx Adapted by Gijs van Oort
%      Heavily simplified in all ways
% - 2013-06-xx Final version which was successfully used for 9 years by Marcel Groothuis and Maarten Bezemer
%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ram-report}[2024/06/25 Robotics and Mechatronics Report document class v2024.2]


%----------------------------------------------------------------------------------------------------------------
%%Add [final] option to the report class to switch between draft and final version of the report
\newif\iffinalversion										%Define new if 
\finalversionfalse											%Default value is false 
\DeclareOption{final}{\finalversiontrue}		%Set to true if final option is given
% Add [lineno] option to the report class to add line numbers to each text line
\newif\iflineno												%Define new if
\linenofalse													%Default value is false
\DeclareOption{lineno}{\linenotrue}				%Set to true if option is given

%% Pass other options to derived class 
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions


\LoadClass[a4paper,openright,twoside,11pt]{book}


% ------------------------------------------------------------------------------------------
% Required packages (first set)

\RequirePackage{ifthen}						% Provides conditional commands in LaTeX documents
\RequirePackage{graphicx}					% Enhanced support for graphics (updates graphics package)
\RequirePackage[hyphens]{url}				% Defines \url command to display url-like texts correctly (for eg line-breaks)
\RequirePackage{ifpdf}
\RequirePackage{pstricks}					% PSTricks is a set of macros that allow the inclusion of PostScript drawings directly inside LaTeX code 
\RequirePackage{xcolor}						% Color extensions, provided more (user-friendly) color commands
\RequirePackage{calc}						% Simple arithmetic in LaTeX commands.
\RequirePackage{caption}					% Caption manipulation


%-------------------------------------------------------------------------------------------------
% For BibTex, BibLatex
%\RequirePackage[round]{natbib}				% BibTex only: Nice bibliography (adds \citep and \citet as well)
\RequirePackage{csquotes}					% Needed for BibLatex

% BibLatex in use, with author-year citations, and citep + citet commands from natbib
\RequirePackage[style=authoryear-comp,backend=biber,natbib=true]{biblatex}
\renewcommand{\nameyeardelim}{, }			% comma+space between name and year in citation.
% Do not work yet (ed. not needed, I guess -- put in your bib file)
% \renewcommand{\finalandcomma}{, }			% Oxford comma before 'and' in author list in references. (?)
% \DefineBibliographyStrings{UKenglish}{	% Specify ed. after Edition term. (?)
% 	edition	= {ed.},
% }

% If really needed use numeric style, numbered / ordered in the bibliography in order of citation
%\RequirePackage[style=numeric-comp,sorting=none,backend=biber,natbib=true]{biblatex}


% ------------------------------------------------------------------------------------------
% Font settings 
% Fonts: Fourier for math 
%        Utopia for rm 
%        Helvetica for sf 
%        Courier for tt 
% Change fourier font 'warnings' into 'info' messages 
\let\my@@font@warning\@font@warning 
\let\@font@warning\@font@info 
%% times.sty package is obsolete (see l2tabu) and is replaced by mathptmx + helvet + courier 
%\RequirePackage{mathptmx}           % Times/Maths \rmdefault 
\RequirePackage{fourier}             % \rmdefault = Utopia, math = fourier font 
\RequirePackage[scaled=.90]{helvet}  % \sfdefault = Scaled Helvetica 
\RequirePackage{courier}             % \ttdefault = Courier 
\RequirePackage{latexsym}            % additional characters from Latex symbol font 
\RequirePackage[T1]{fontenc} 
% turn on the font warnings again 
\let\@font@warning\my@@font@warning 


%-----------------------------------------------------------------------------------------------
%% Include PDF hyperref, and perform default settings (ok for all documents)
\RequirePackage[colorlinks=true,bookmarks=true,bookmarksnumbered=true,plainpages=false,unicode=true]{hyperref}
\hypersetup{%
	pdfcreator = {LaTeX},%
	pdfproducer = {pdfLaTeX},%
	pdfstartview={FitH},%
	%a4paper=true,%
}%

% Names to use in Hyperrefs \autoref
% Names for sections and similar:
\renewcommand{\chapterautorefname}{Chapter}
\renewcommand{\partautorefname}{Part}
\renewcommand{\sectionautorefname}{Section}
\renewcommand{\subsectionautorefname}{Section}
\renewcommand{\subsubsectionautorefname}{Section}
% Names for figures and tables:
\renewcommand{\figureautorefname}{Figure}
\newcommand{\subfigureautorefname}{Figure}
\renewcommand{\tableautorefname}{Table}
\newcommand{\subtableautorefname}{Table}

\RequirePackage[all]{hypcap}		% Correct anchors for figures and tables to be above the float


%------------------------------------------------------------------------------------------------
%% Create document information
% Title
\let\title@org\title
\newcommand{\settitle}[1]{\title{#1}}
\renewcommand{\title}[1]{%
\def\doctitle{#1\iffinalversion\else\ (Draft)\fi}%
\hypersetup{pdftitle={#1}}%
\title@org{#1}%
\def\rro@title{#1}%
}

% Author affiliation
\newcommand{\setauthoraffiliation}[1]{\def\docauthoraffiliation{#1}}

% Author
\let\author@org\author
\newcommand{\setauthor}[1]{\author{#1}}
\renewcommand{\author}[1]{%
\def\docauthor{#1}%
\hypersetup{pdfauthor={#1, \docauthoraffiliation}}%
\author@org{#1}%
\def\rro@author{#1}%
}

% Subject
\newcommand{\setsubject}[1]{\def\docsubject{#1}\hypersetup{pdfsubject={#1}}}

% Keywords
\newcommand{\setkeywords}[1]{\def\dockeywords{#1}\hypersetup{pdfkeywords={#1}}}

% Use these defaults:
% We cannot use the \title command directly, since it results in illegal PDF chars
\def\doctitle{{\color{red}No \texttt{$\backslash$title} defined!}}
\title@org{{\color{red}No \texttt{$\backslash$title} defined!}}
\def\rro@title{No title defined!}

% We cannot use the \author command directly, since it results in illegal PDF chars
\def\docauthor{{\color{red}No \texttt{$\backslash$author} defined!}}
\author@org{{\color{red}No \texttt{$\backslash$author} defined!}}
\def\rro@author{No author defined!}

\setauthoraffiliation{Robotics and Mechatronics, University of Twente}

% appear to not working anymore (since merging of settings in class file)
%\setsubject{}
%\setkeywords{Robotics, Embedded Systems}


%----------------------------------------------------------------------------------------- 
%% Change captions (requires caption package included by the subfig package)
% See captions.pdf for more settings, like hanging and indenting captions
\captionsetup{font={small}}
\captionsetup{labelfont={bf}}
%\captionsetup{labelsep=endash}


% --------------------------------------------------------------------------
% Conditional package includes dependent on the class options 
\iffinalversion
	% Process final version stuff
\else
	% Process options for the draft mode
	\iflineno
		\RequirePackage{lineno}	% Show line numbers for reviewing purposes (Ubuntu: texlive-humanities package)
		\linenumbers[1]
	\fi % lineno
\fi % finalversion


% ------------------------------------------------------------
% Define the cleardoublepage command to empty the entire page
\def\cleardoublepage{%
	\clearpage%
	\if@twoside%
		\ifodd%
			\c@page%
		\else%
			\hbox{}%
			\thispagestyle{plain}%
			\newpage%
			\if@twocolumn%
				\hbox{}%
				\newpage%
			\fi%
		\fi%
	\fi%
}


%----------------------------------------------------------------------------------
%% Redefine the chapter heading layout (original in book.cls) 
% (Comments show modifications)
\def\@makechapterhead#1{%
 \vspace*{0pt}%                                           Less spacing
 {\parindent \z@ \raggedright \normalfont
  \ifnum \c@secnumdepth >\m@ne
    \if@mainmatter
      \LARGE\bfseries \textsf{\thechapter} \space%        Smaller font size chapter number
      %\par\nobreak%                                      Keep name on same line 
      %\vskip 20\p@%                                      No spacing between number and name (same line
    \fi
  \fi
  \interlinepenalty\@M
  \LARGE \bfseries \textsf{#1}\par\nobreak%               Smaller font size for chapter name 
  \vskip 10\p@%                                           Less spacing below
 }%
}%


%-------------------------------------------------------------------------------
%% Redefine the hidden chapter heading layout (original in book.cls)
% (Comments show modifications)
\def\@makeschapterhead#1{%
  \vspace*{0pt}%									% Less spacing
  {\parindent \z@ \raggedright
  	\normalfont
    \interlinepenalty\@M
    \LARGE \bfseries \textsf{#1}\par\nobreak		% Smaller chpater name
    \vskip 10\p@									% Less spacing below
  }
}%


%--------------------------------------------------------------------------------
% Grs: fix table of contents command: kick @mkboth outside the \chapter* 
%      to prevent problems with @mkboth in the \pdfbookmark command, 
%      resulting in strange characters in the bookmark list 
\renewcommand\tableofcontents{% 
    \if@twocolumn 
      \@restonecoltrue\onecolumn 
    \else 
      \@restonecolfalse 
    \fi 
    \chapter*{\contentsname} 
	\@mkboth{% 
       \MakeUppercase\contentsname}{\MakeUppercase\contentsname}% 
	\@starttoc{toc}% 
	\if@restonecol\twocolumn\fi 
} 


%----------------------------------------------------------------------
%% Add hidden chapters to the pdfbookmarks
\ifpdf
  \newcounter{hiddenchapter}
\fi
\let\@makeschapterhead@orig\@makeschapterhead
\def\@makeschapterhead#1{%
  \ifpdf
    \refstepcounter{hiddenchapter}
    \label{chapters.\thehiddenchapter.0}
    \schapter@addmarks{#1}
  \fi
  \@makeschapterhead@orig{#1}
}
% Separate macro for the actual addition,
% so it can be easily changed for the bibliography
\def\schapter@addmarks#1{
\pdfbookmark[0]{#1}{chapters.\thehiddenchapter}
}

% \@startsection {NAME}{LEVEL}{INDENT}{BEFORESKIP}{AFTERSKIP}{STYLE} 
%            optional * [ALTHEADING]{HEADING}
%    Generic command to start a section.  
%    NAME       : e.g., 'subsection'
%    LEVEL      : a number, denoting depth of section -- e.g., chapter=1,
%                 section = 2, etc.  A section number will be printed if
%                 and only if LEVEL < or = the value of the secnumdepth
%                 counter.
%    INDENT     : Indentation of heading from left margin
%    BEFORESKIP : Absolute value = skip to leave above the heading.  
%                 If negative, then paragraph indent of text following 
%                 heading is suppressed.
%    AFTERSKIP  : if positive, then skip to leave below heading,
%                       else - skip to leave to right of run-in heading.
%    STYLE      : commands to set style
%  If '*' missing, then increments the counter.  If it is present, then
%  there should be no [ALTHEADING] argument.  A sectioning command
%  is normally defined to \@startsection + its first six arguments.

%% renew the other section commands as well
\renewcommand\section{\@startsection {section}{1}
                                    {\z@}   % INDENT: 0mm
                                    {1.5ex} % BEFORESKIP
                                    {0.1ex} % AFTERSKIP
                                    {\normalfont\large\bfseries}}

\renewcommand\subsection{\@startsection{subsection}{2}{0mm}%
                                    {1.5ex}%
                                    {0.1ex}%
                                    {\normalfont\normalsize\bfseries}}

\renewcommand\subsubsection{\@startsection{subsubsection}{3}{0mm}%
                                    {1ex}%
                                    {0.1ex}%
                                    {\normalfont\normalsize\bfseries}}

\renewcommand\paragraph{\@startsection{paragraph}{4}{0mm}%
                                    {1ex}%
                                    {-1em}%
                                    {\normalfont\normalsize\bfseries}}

\renewcommand\subparagraph{\@startsection{subparagraph}{5}{0mm}%
                                    {1ex}%
                                    {-1em}%
				                    {\normalfont\normalsize\bfseries}}

%%Redo the way LaTeX makes up the chapter and section marks
%\renewcommand{\chaptermark}[1]{%
%  \markboth{{\thechapter.\ #1}}{}}
%\renewcommand{\sectionmark}[1]{%
% \markright{#1}}

\renewcommand{\chaptermark}[1]{%
  \markboth{{#1}}{}}
\renewcommand{\sectionmark}[1]{%
 \markright{#1}}


% ------------------------------------------------------------------------------------------
%% Redefine itemize environment for closer spacing
\renewenvironment{itemize}%
  {\begin{list}{\labelitemi}%
	  {\setlength{\leftmargin}{2.5em}%
	   \setlength{\itemsep}{-\parsep}%
	   \setlength{\topsep}{-\parskip}}%
   }{\end{list}}

%% Redefine enumerate environment for closer spacing
\renewenvironment{enumerate}%
{\begin{list}{\arabic{enumi}.}%
	  {\setlength{\leftmargin}{2.5em}%
	   \setlength{\itemsep}{-\parsep}%
	   \setlength{\topsep}{-\parskip}%%
	   \usecounter{enumi}}%
 }{\end{list}}


% ------------------------------------------------------------------------------------------
%% Page sizes: top to bottom
\setlength{\topmargin}{-1cm} %results in one inch topmargin
\setlength{\headheight}{14pt} %this is where the header resides
\setlength{\headsep}{22pt}
%% Start of text area
\setlength{\topskip}{0mm}
\setlength{\textheight}{245mm}
%% end of text area
\setlength{\footskip}{33pt} %equals headsep plus headheight
%\setlength{\footheight}{14pt}%this is where the footer resides

%% Page sizes, left to right
\setlength{\oddsidemargin}{0.6cm} %make room for the binding
\setlength{\evensidemargin}{0cm}  %make room for the binding 
\setlength{\textwidth}{150mm} %equal to linewidth
\setlength{\linewidth}{150mm} %equal to textwidth
% \setlength{\linespread}{1.05pt} %distance between two lines


% ------------------------------------------------------------------------------------------
%% Set depth of the table of contents
\setcounter{tocdepth}{1}


% ------------------------------------------------------------------------------------------
%% Do not indent new paragraphs
\setlength{\parindent}{0em} % No indent

%% Space between paragraphs
\setlength{\parskip}{0.33\baselineskip}

%% Allow some tolerance in line- and page breaking
\tolerance 1414
\hbadness 1414
\emergencystretch 1.5em
\hfuzz 0.3pt
\widowpenalty=10000 % Do not allow widows (title of section of previous page)
\clubpenalty=10000  % and orphans (last line of par on new page)
\vfuzz \hfuzz
\raggedbottom


% % ------------------------------------------------------------------------------------------
% % Bibliography settings -- only for BibTex; gives errors while using BibLaTeX
% % Name for the bibliography
% \renewcommand{\refname}{Bibliography}

% %% Modify the natbib bibliography to add a label for the pdfbookmarks
% %% and removes junk from pdfbookmarks (by using \bibname instead of ##1)
% % Set the space between bibitems in the bibliography
% \setlength{\bibsep}{1mm}

% %% Add bibliography to TOC
% \let\bibliography@orig\bibliography
% \def\bibliography#1{
% \bgroup					% Open local scope (prevent changes to be permanent)
% 						% Override \schapter@addmarks to add hidden chapter to both  TOC and pdfbookmarks
% \def\schapter@addmarks##1{\addcontentsline{toc}{chapter}{\bibname}}
% \bibliography@orig{#1}	% Invoke original bibliography macro
% \egroup					% Close local scope
% }


% ------------------------------------------------------------------------------------------
% PDF settings: colors for clickable references
\definecolor{docurl}{rgb}{0.05,0.32,0.66}     %Blue
\definecolor{docfile}{rgb}{0.05,0.32,0.66}    %Blue
\hypersetup{
	linkcolor=., % Use color of surrounding text
	citecolor=.,
	filecolor=docfile,
	urlcolor=docurl
	}


%-----------------------------------------------------------------------------------
% Header and Footer settings
% use defaults for RaM research group; can be overridden in my-settings.tex, or similar

\RequirePackage{fancyhdr}		% Advanced header manipulation

%% Setup the headers and footers (for RaM templates)
\pagestyle{fancy} %use the fancy style
\fancyhf{} %clear headers and footers

%% Change the header and footerstyle of normal pages 
\fancyhead[RO,LE]{\thepage}
\fancyhead[RE]{\renewcommand\\{\unskip\space|\space\ignorespaces}\doctitle} % Change newline to '|'
\fancyhead[LO]{\leftmark}
\fancyfoot[RE]{University of Twente}
\fancyfoot[LO]{Robotics and Mechatronics}

\iffinalversion
	\fancyfoot[CO,CE]{\docauthor}
\else
	% Add current date, and if datetime package is present, apply a nice formatting
	\fancyfoot[CO,CE]{\docauthor, \ifthenelse{\isundefined{\ddmmyyyydate} }{%
	\today
	}{ %else
	% Use day-month-year (numerical) and only make the changes temporary
	% using {} so the document date type is not influenced!
	{\def\dateseparator{-}\ddmmyyyydate\today}}%
	}
\fi	

%% Change the header and footerstyle of chapter pages (1st page chapter + frontmatter)
\fancypagestyle{plain}{%
	\fancyhf{} %clear headers and footers
	\fancyhead[RO,LE]{\thepage}
	\fancyhead[RE]{\renewcommand\\{\unskip\space|\space\ignorespaces}\doctitle} % Change newline to '|'
	\fancyfoot[RE]{University of Twente}
	\fancyfoot[LO]{Robotics and Mechatronics}
	\iffinalversion
		\fancyfoot[CO,CE]{\docauthor}
	\else
		% Add current date, and if datetime package is present, apply a nice formatting
		\fancyfoot[CO,CE]{\docauthor, \ifthenelse{\isundefined{\ddmmyyyydate} }{%
		\today
		}{ %else
		% Use day-month-year (numerical) and only make the changes temporary
		% using {} so the document date type is not influenced!
		{\def\dateseparator{-}\ddmmyyyydate\today}}%
		}
		
		% Add (Draft) to pages containing the start of a new chapter, normally they have an empty header
		\fancyhead[RO]{(Draft)}
	\fi	
}%

\ifpdf
	\RequirePackage{pdfpages}
	\pdfminorversion=6 % Don't show warnings like: ``PDF inclusion: found PDF version <1.x>, but at most version <1.4> allowed
\fi	

%%Set header and footer sizes
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}


%----------------------------------------------------------------------------------------
% required packages, second set

\RequirePackage{babel}							% Language-specific support
\RequirePackage{booktabs}						% nice tables
\RequirePackage{caption}						% style captions
\RequirePackage{subcaption}						% subcaptions / tables. NOT compatible with IEEE templates
\RequirePackage{float}							% Improved interface for floating objects (eg figures, tables, ...)
\RequirePackage{enumitem}						% styling for enumerate environments
\RequirePackage{listings}						% syntax highlighting; for (external) files also
\RequirePackage{amsmath}						% enhancements for formulas
\RequirePackage{datetime}						% display current date and time
\RequirePackage{eurosym}						% defines \euro to display as euro symbol
\RequirePackage{verbatim}						% adds verbatim environment
\RequirePackage{xcolor}
\RequirePackage{url}
\RequirePackage{dirtree}						% draw directory structures
\RequirePackage{verbatimbox}
\RequirePackage{mathtools} % for \mathclap
\RequirePackage{graphicx}
\RequirePackage{acro}                           % Add acronyms package

\RequirePackage{requirements}					% formatting for requirements

% passes [final] to notes and rro packages in the final version 
\iffinalversion
	\RequirePackage[final]{notes}				% Add note commands, [final] removes all notes from the document
	\RequirePackage[final]{rro}  				% Add Rich Report Outline support, [final] removes all RRO output from document
\else
	\RequirePackage{notes}     					% Add note commands
	\RequirePackage{rro}         				% Add Rich Report Outline support
\fi


% ------------------------------------------------------------------------------------------
%% Spacing possibilities for captions are available as well
% See captions.pdf for all options!
\captionsetup{font=small,labelfont=bf}

%% Center all figures by default
%% http://tex.stackexchange.com/questions/2651/should-i-use-center-or-centering-for-figures-and-tables
%\makeatletter
\g@addto@macro\@floatboxreset\centering
%\makeatother


% ------------------------------------------------------------------------------------------
%% abbreviation making
\newcommand{\abbr}[1]{(\textit{#1})}


% ------------------------------------------------------------------------------------------
%lstlisting settings
\lstset{	
		aboveskip=0.33\baselineskip,%
		belowskip=0.33\baselineskip,
		numbers=none, %no line numbers
		language=,% No (default) code language in the document
		xleftmargin=1em,
		framexleftmargin=0.5em,
		xrightmargin=1em,
		framexrightmargin=0.5em,
		tabsize=3,
		morecomment=[s][\itshape]{<}{>}, %also define <> as comment
		morecomment=[s][\itshape]{[}{]}, %also define [] as comment
		basicstyle=\ttfamily, % mono-space font
		showstringspaces=false, % Don't put 'underscores' ,_, in strings (it's ugly)
		keepspaces=true, % Preserve whitespaces (by default it can drop spaces `to fix column alignment')
		breaklines=true,
		breakatwhitespace=true
}

%lstinline with empty language definition
\lstdefinelanguage{empty}{}
\newcommand{\mylstinline}[1]{{\lstinline[language=empty]{#1}}}
\newcommand{\vrb}{\lstinline[language=empty,basicstyle=\ttfamily]} % Alternative verb; just use same as verb (i.e., \vrb|bla_bla| )

% Default value of top separator (empty space) of lists
\setlist{topsep=0pt, itemsep=0pt,parsep=0pt}
