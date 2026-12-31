\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{greaseproofita}[2026/12/30]
% The class option szary prints the book in black only.
\DeclareOption*{\PassOptionsToPackage{\CurrentOption}{styl}}
\ProcessOptions\relax
\LoadClass[11pt]{book}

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
% TeXGyrePagellaX has no Cyrillic and no accented Greek: set both scripts in Libertinus Serif.
\babelprovide[import, onchar=fonts]{russian}
\babelprovide[import, onchar=fonts]{greek}
\babelfont[russian, greek]{rm}[
    Extension=.otf,
    UprightFont=*-Regular,
    ItalicFont=*-Italic,
    BoldFont=*-Bold,
    BoldItalicFont=*-BoldItalic,
    Scale=MatchLowercase,
]{LibertinusSerif}
\RequirePackage[utf8]{inputenc}

% The number of a chapter in words.
\newcommand{\rozdzialslownie}[1]{Capitolo \ifcase#1\or primo \or secondo \or terzo \or quarto \or quinto \or sesto \or settimo \or ottavo \or nono \or decimo \or undicesimo \or dodicesimo \else #1\fi}

\RequirePackage{styl}
% No line ends with "p."; \powtorz repeats a sign in the Polish book only.
\poprawiajwiersze{p}
% The same space after a full stop as between words, as Italian printers set it.
\frenchspacing
\hypersetup{pdflang=it}
\newcommand{\powtorz}[1]{}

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

\makeindex[title=Indice, options=-s skorowidz.ist]
\makeindex[name=persons, title=Indice delle persone, options=-s skorowidz.ist]

\newcommand{\todofoot}[1]{\znakdozrobienia\footnote{Da rielaborare: #1}}

\newcommand{\ita}[1]{#1}
\newcommand{\pol}[1]{}
