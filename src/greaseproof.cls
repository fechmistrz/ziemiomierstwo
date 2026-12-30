\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{greaseproof}[2026/12/30]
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

\RequirePackage[polish]{babel}
\RequirePackage{polski}
% Keep one-letter words off the ends of lines.
\RequirePackage[defaults=false]{luavlna}
\AtBeginDocument{\singlechars{polish}{AaIiOoUuWwZz}}
% Keep the page number next to its "s." in \cite[s. 41]{...}, and the hyphen next
% to the parenthesis in (Neuberga-)Pedoego.
\directlua{luatexbase.add_to_callback("process_input_buffer", function(line)
    line = string.gsub(line, "([[ ,;(]s[.]) ([0-9])", "\csstring\%1\string~\csstring\%2")
    return (string.gsub(line, "([a-z])-[)]([A-Z])", "\csstring\%1\string\\mbox{-})\csstring\%2"))
end, "greaseproof.lamanie")}

% The number of a chapter in words.
\newcommand{\rozdzialslownie}[1]{Rozdział \ifcase#1\or pierwszy \or drugi \or trzeci \or czwarty \or piąty \or szósty \or siódmy \or ósmy \or dziewiąty \or dziesiąty \or jedenasty \or dwunasty \else #1\fi}

\RequirePackage{styl-wspolny}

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

\makeindex[title=Skorowidz]
\makeindex[name=persons,title=Indeks osób]

\newcommand{\todofoot}[1]{\znakdozrobienia\footnote{Do zrobienia: #1}}

\newcommand{\ita}[1]{}
\newcommand{\pol}[1]{#1}
