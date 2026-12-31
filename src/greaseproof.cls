\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{greaseproof}[2026/12/30]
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

\RequirePackage[polish]{babel}
\RequirePackage{polski}
% Keep one-letter words off the ends of lines.
\RequirePackage[defaults=false]{luavlna}
\AtBeginDocument{\singlechars{polish}{AaIiOoUuWwZz}}

% The number of a chapter in words.
\newcommand{\rozdzialslownie}[1]{Rozdział \ifcase#1\or pierwszy \or drugi \or trzeci \or czwarty \or piąty \or szósty \or siódmy \or ósmy \or dziewiąty \or dziesiąty \or jedenasty \or dwunasty \else #1\fi}

\RequirePackage{styl}
% Polish typesetting: no line ends with "s." or "tw.", and a formula broken at
% a sign repeats the sign on the next line (\powtorz does it by hand in displays).
\poprawiajwiersze{s, tw, np, ok, św}
\powtarzajznaki
\hypersetup{pdflang=pl}
\newcommand{\powtorz}[1]{#1}

\newcounter{counter}
\numberwithin{counter}{section}
\theoremstyle{wynik}
\newtheorem{theorem}[counter]{Twierdzenie}
\newtheorem{proposition}[counter]{Fakt}
\newtheorem{lemma}[counter]{Lemat}
\newtheorem{corollary}[counter]{Wniosek}
\newtheorem{conjecture}[counter]{Hipoteza}
\newtheorem*{euclidelement}{Element Euklidesa}
\theoremstyle{okreslenie}
\newtheorem{definition}[counter]{Definicja}
\newtheorem{axiom}[counter]{Aksjomat}
\theoremstyle{zadanie}
\newtheorem{problem}[counter]{Problem}
\newtheorem{geoconstruction}[counter]{Konstrukcja}
\newtheorem{exercise}[counter]{Ćwiczenie}
\newtheorem{integral}[counter]{Całka}
\theoremstyle{przyklad}
\newtheorem{example}[counter]{Przykład}
\newtheorem{warning}[counter]{Uwaga}
\newtheorem{tobedone}[counter]{Wymaga przeredagowania}

\makeindex[title=Skorowidz, options=-s skorowidz.ist]
\makeindex[name=persons, title=Indeks osób, options=-s skorowidz.ist]

\newcommand{\todofoot}[1]{\znakdozrobienia\footnote{Do zrobienia: #1}}

\newcommand{\ita}[1]{}
\newcommand{\pol}[1]{#1}
