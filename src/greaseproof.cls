\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{greaseproof}[2024/08/28]
\LoadClass{book}

\RequirePackage[
	paperwidth=6.125in,
	paperheight=9.25in,
	left=0.6in,
	right=0.6in,
	top=0.8in,
	bottom=0.8in,
	twoside,
	% showframe,
	headsep=0.2in,
]{geometry}

\RequirePackage{graphicx}
\graphicspath{{images/}}
\RequirePackage{tikz}

\RequirePackage{calc}
\RequirePackage[toc]{appendix}

\RequirePackage{float}

\RequirePackage{fontspec}
% Computer Modern with Greek and Cyrillic letters, which the default Latin Modern lacks.
\setmainfont{cmun}[Extension=.otf, UprightFont=*rm, ItalicFont=*ti, BoldFont=*bx, BoldItalicFont=*bi]
\RequirePackage[polish]{babel}

\RequirePackage{polski}

\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{amsthm}

\theoremstyle{plain}
\newcounter{counter}
\numberwithin{counter}{section}
\newtheorem{conjecture}[counter]{Hipoteza}
\newtheorem{geoconstruction}[counter]{Konstrukcja}
\newtheorem{exercise}[counter]{Ćwiczenie}
\newtheorem{integral}[counter]{Całka}
\newtheorem{corollary}[counter]{Wniosek}
\newtheorem{definition}[counter]{Definicja}
\newtheorem{problem}[counter]{Problem}
\newtheorem{example}[counter]{Przyk\l{}ad}
\newtheorem{axiom}[counter]{Aksjomat}
\newtheorem{lemma}[counter]{Lemat}
\newtheorem{proposition}[counter]{Fakt}
\newtheorem{theorem}[counter]{Twierdzenie}
\newtheorem{warning}[counter]{Uwaga}
\newtheorem{tobedone}[counter]{Wymaga przeredagowania}

\theoremstyle{plain}
\newtheorem*{euclidelement}{Element Euklidesa}

% https://tex.stackexchange.com/questions/22012/hyperref-and-imakeidx-do-not-work-together
\RequirePackage{imakeidx}

\RequirePackage[pdfusetitle]{hyperref}
% add [backref] for links from bib entries to citations
% add [pdfusetitle] for metadata
\hypersetup{hidelinks}

\RequirePackage{tkz-euclide}
\RequirePackage{subcaption}

\RequirePackage{makeidx}
\makeindex[title=Skorowidz]
\makeindex[name=persons,title=Indeks osób]

\RequirePackage{comment}
% \includecomment{comment}
\RequirePackage{tikz}
\usetikzlibrary{calc}

\newcommand{\loremipsum}{Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse nisl purus, ultricies et ante quis, iaculis imperdiet justo. Proin tristique turpis a tortor eleifend lobortis. Vestibulum odio nisi, tempor sed scelerisque ac, aliquet a lorem. Proin ullamcorper nibh eget augue placerat lobortis. Quisque ac commodo libero, fringilla dictum purus. Proin nec massa vitae lorem eleifend lacinia. Praesent rhoncus ultricies ullamcorper. Fusce vel viverra purus, nec rhoncus massa. Etiam nisl lorem, cursus vel est sit amet, mattis venenatis magna. Vestibulum id risus sit amet nisi congue ultrices id nec ex.}
\newcommand{\todofoot}[1]{(!)\footnote{Do zrobienia: #1}}

\newcommand{\ita}[1]{}
\newcommand{\pol}[1]{#1}
