\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{greaseproofita}[2026/12/30]
% The look is a class option: klasyka, podrecznik or almanach.
% Add szary to print the book in black only.
\DeclareOption*{\PassOptionsToPackage{\CurrentOption}{styl-wspolny}}
\ProcessOptions\relax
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

\RequirePackage[italian]{babel}

% The number of a chapter in words.
\newcommand{\rozdzialslownie}[1]{Capitolo \ifcase#1\or primo \or secondo \or terzo \or quarto \or quinto \or sesto \or settimo \or ottavo \or nono \or decimo \or undicesimo \or dodicesimo \else #1\fi}

\RequirePackage{styl-wspolny}

\newcounter{counter}
\numberwithin{counter}{section}
\theoremstyle{wynik}
\newtheorem{theorem}[counter]{Teorema}
\newtheorem{proposition}[counter]{Fatto}
\newtheorem{lemma}[counter]{Lemma}
\newtheorem{corollary}[counter]{Corollario}
\newtheorem{conjecture}[counter]{Congettura}
\newtheorem*{euclidelement}{Elemento di Euclide}
\theoremstyle{okreslenie}
\newtheorem{definition}[counter]{Definizione}
\newtheorem{axiom}[counter]{Assioma}
\theoremstyle{zadanie}
\newtheorem{problem}[counter]{Problema}
\newtheorem{geoconstruction}[counter]{Costruzione geometrica}
\newtheorem{exercise}[counter]{Esercizio}
\newtheorem{integral}[counter]{Integrale}
\theoremstyle{przyklad}
\newtheorem{example}[counter]{Esempio}
\newtheorem{warning}[counter]{Avvertenza}
\newtheorem{tobedone}[counter]{Da rielaborare}

\makeindex[title=Indice]
\makeindex[name=persons,title=Indice delle persone]

\newcommand{\todofoot}[1]{\znakdozrobienia\footnote{Da rielaborare: #1}}

\newcommand{\ita}[1]{#1}
\newcommand{\pol}[1]{}
