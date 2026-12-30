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
Wybiera go opcja klasy w `src/ziemiomierstwo.tex`:
```
\documentclass[klasyka]{greaseproof}
```
- `klasyka`: jedna oś, kapitaliki, prawie bez zieleni;
- `podrecznik`: dwa kroje pisma, kreski na marginesie mówią, czym jest wypowiedź;
- `almanach`: fryzy, słońca i księżyc, wszystko z trójkątów i kół.

Dopisane `szary` (na przykład `[almanach, szary]`) zamienia zieleń na szarość, do druku samą czernią.
To, co wspólne, jest w `src/styl-wspolny.sty` (tam też jedyna definicja zieleni), reszta w `src/styl-*.sty`.
Kroje pisma pochodzą z pełnego TeX Live.
