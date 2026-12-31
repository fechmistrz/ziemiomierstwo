# ziemiomierstwo
Przewodnik po geometrii nowej i nowej.

Narzędzie do poprawiania składni dokumentu dwujęzykowego:
```
fiks() {
    perl -pi -e 's/^(\s*)\\pol\{(.*?)\}$/$1$2 % lang-pl/; s/^(\s*)\\ita\{(.*?)\}$/$1$2 % lang-it/' "$1";
}

fuks() {
    next_geo_file="$(rg -il 'eksperymentalne tłumaczenie na włoski' | xargs wc -c | grep src/ | shuf -n 3 | sort -g | tail -n 2 | head -n 1  | awk '{print $2}')";
    echo "next_geo_file = ${next_geo_file}";

    # "git tree" is not a real git subcommand; this uses a graph log so the
    # commit hash lands in the same column ($2) that a "git tree" alias would produce.
    git show "$(git log --graph --oneline --follow -- ${next_geo_file} | fzf | awk '{print $2}'):${next_geo_file}" > /tmp/geometry.tex;
    
    code "${next_geo_file}" /tmp/geometry.tex;
}
```

NE geometry: seen but not revealed by Gauss, and developed in all its glory by Bolyai and Lobachevsky.

## Wygląd książki
Jeden styl, podręcznikowy: XCharter (tekst i wzory) i Fira Sans (tytuły), a kreski i tła mówią, czym jest wypowiedź.
- `src/styl.sty`: cały wygląd. Tam jest jedyna definicja zieleni i liczba wierszy na stronie (`\wierszynastronie`).
- `src/styl.lua`: to, czego sam TeX nie robi. Powtarza znak we wzorze złamanym między wierszami, wyrównuje dół stron, układa skorowidz po polsku, stawia półpauzy w zakresach stron i lat.
- `src/skorowidz.ist`: litery nad grupami haseł w skorowidzu.

Opcja `szary` zamienia zieleń na szarość, do druku samą czernią:
```
\documentclass[szary]{greaseproof}
```
Kroje pisma pochodzą z pełnego TeX Live. Skorowidz buduje `makeindex` wywoływany przez LaTeX-a, więc wystarczy `make`.
