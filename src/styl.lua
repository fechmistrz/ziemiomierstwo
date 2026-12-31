-- What the look of the book needs from Lua. Loaded by styl.sty.
styl = styl or {}

-- Pages -----------------------------------------------------------------------
-- A page is stretched to the full height only if its glue can take it. A page
-- that would need more (a drawing or a box did not fit) is left short instead.
styl.rozciagniecie = 1.6
function styl.dopelna()
    local klej, pudla = node.id("glue"), { [node.id("hlist")] = true, [node.id("vlist")] = true, [node.id("rule")] = true }
    local b = tex.box[255]
    local tak = false
    if b and not (b.glue_sign == 1 and b.glue_order > 0) then
        local rozciaganie = 0
        for n in node.traverse_id(klej, b.list) do
            if n.stretch_order == 0 then rozciaganie = rozciaganie + n.stretch end
        end
        local zwykla = node.vpack(node.copy_list(b.list))
        local brak = b.height + b.depth - zwykla.height - zwykla.depth
        node.free(zwykla)
        -- Space below the last line is not part of the page: a title that moved to
        -- the next page leaves its skip there. Count it as missing and take it out.
        local n = node.tail(b.list)
        while n and not pudla[n.id] do
            if n.id == klej then
                brak = brak + n.width
                if n.stretch_order == 0 then rozciaganie = rozciaganie - n.stretch end
                n.width, n.stretch, n.shrink = 0, 0, 0
            end
            n = n.prev
        end
        tak = brak <= 0 or (rozciaganie > 0 and brak <= styl.rozciagniecie * rozciaganie)
    end
    if styl.sledz then
        texio.write_nl("log", string.format("STRONA %d %s sign=%d order=%d set=%.3f",
            tex.count[0], tak and "pelna" or "krotka", b.glue_sign, b.glue_order, b.glue_set))
    end
    tex.sprint(tak and "\\dopelnatrue" or "\\dopelnafalse")
end

-- A line that ends with a colon announces what follows: no page ends after it.
function styl.zapowiedzi()
    local wiersz, glif = node.id("hlist"), node.id("glyph")
    luatexbase.add_to_callback("post_linebreak_filter", function(head)
        local ostatni = node.tail(head)
        while ostatni and ostatni.id ~= wiersz do ostatni = ostatni.prev end
        local znak = ostatni and node.tail(ostatni.head)
        while znak and znak.id ~= glif do znak = znak.prev end
        styl.pozapowiedzi = znak ~= nil and znak.char == 58
        if styl.pozapowiedzi then
            local kara = node.new("penalty")
            kara.penalty = 10000
            node.insert_after(head, node.tail(head), kara)
        end
        return head
    end, "styl.zapowiedzi")
end

function styl.czyzapowiedz()
    tex.sprint(styl.pozapowiedzi and "1" or "0")
end

-- Formulas in the text ----------------------------------------------------------
-- Polish rule: a formula broken at a sign repeats the sign on the next line.
function styl.powtarzajznaki()
    local kara, glif, pudlo = node.id("penalty"), node.id("glyph"), node.id("hlist")
    luatexbase.add_to_callback("post_mlist_to_hlist_filter", function(head, rodzaj, kary)
        if not kary then return head end
        local p = head
        while p do
            local nast, znak = p.next, p.prev
            if p.id == kara and znak and nast and (znak.id == glif or znak.id == pudlo)
                and (p.penalty == tex.relpenalty or p.penalty == tex.binoppenalty) then
                local d = node.new("disc")
                d.penalty = p.penalty
                d.post = node.copy(znak)
                head = node.insert_before(head, p, d)
                head = node.remove(head, p)
                node.free(p)
            end
            p = nast
        end
        return head
    end, "styl.powtarzajznaki")
end

-- Names -----------------------------------------------------------------------
-- A word that begins with a capital letter is mostly a name, and foreign names
-- break badly by Polish or Italian rules. Such a word is hyphenated only to save
-- a line from being very loose.
function styl.nazwiska(kara)
    local dzielenie, glif, kern = node.id("disc"), node.id("glyph"), node.id("kern")
    luatexbase.add_to_callback("pre_linebreak_filter", function(head)
        for d in node.traverse_id(dzielenie, head) do
            if d.subtype == 3 then
                local n, pierwszy = d.prev, nil
                while n and (n.id == glif or n.id == dzielenie or (n.id == kern and n.subtype == 0)) do
                    if n.id == glif then pierwszy = n end
                    n = n.prev
                end
                local mala = pierwszy and tex.getlccode(pierwszy.char)
                if mala and mala ~= 0 and mala ~= pierwszy.char then d.penalty = kara end
            end
        end
        return head
    end, "styl.nazwiska")
end

-- Index -----------------------------------------------------------------------
-- makeindex sorts bytes, so every entry gets a key in plain letters. A tilde
-- after the letter puts ą after a, ł after l and so on, as in the Polish alphabet.
local litery = {}
for litera, odmiany in pairs({
    a = "àáâãäåāă", c = "çč", d = "ďđ", e = "èéêëēěė", g = "ğ", i = "ìíîïī", l = "ľĺ", n = "ñň",
    o = "òôõöőøō", r = "ř", s = "šş", t = "ťţ", u = "ùúûüűůū", y = "ýÿ", z = "ž",
    A = "ÀÁÂÃÄÅĀĂ", C = "ÇČ", D = "ĎĐ", E = "ÈÉÊËĒĚĖ", G = "Ğ", I = "ÌÍÎÏĪ", L = "ĽĹ", N = "ÑŇ",
    O = "ÒÔÕÖŐØŌ", R = "Ř", S = "ŠŞ", T = "ŤŢ", U = "ÙÚÛÜŰŮŪ", Y = "ÝŸ", Z = "Ž",
}) do
    for odmiana in odmiany:gmatch(utf8.charpattern) do litery[odmiana] = litera end
end
for odmiana, klucz in pairs({
    ["ą"] = "a~", ["ć"] = "c~", ["ę"] = "e~", ["ł"] = "l~", ["ń"] = "n~", ["ó"] = "o~",
    ["ś"] = "s~", ["ź"] = "z~", ["ż"] = "z~~",
    ["Ą"] = "A~", ["Ć"] = "C~", ["Ę"] = "E~", ["Ł"] = "L~", ["Ń"] = "N~", ["Ó"] = "O~",
    ["Ś"] = "S~", ["Ź"] = "Z~", ["Ż"] = "Z~~",
}) do
    litery[odmiana] = klucz
end

function styl.klucz(haslo)
    local reszta = ""
    local kreska = haslo:find("|", 1, true)
    if kreska then haslo, reszta = haslo:sub(1, kreska - 1), haslo:sub(kreska) end
    local poziomy = {}
    for poziom in (haslo .. "!"):gmatch("(.-)!") do
        if not poziom:find("@", 1, true) then
            local klucz = poziom:gsub(utf8.charpattern, litery)
            if klucz ~= poziom then poziom = klucz .. "@" .. poziom end
        end
        poziomy[#poziomy + 1] = poziom
    end
    tex.sprint(-2, table.concat(poziomy, "!") .. reszta)
end

-- Lines of the chapters -------------------------------------------------------
-- The chapters stay as typed. On the way in, a hyphen between page numbers or
-- years becomes a dash, and a space that must not end a line becomes a tie.
function styl.poprawiajwiersze(skroty)
    local wzorce = {}
    for skrot in skroty:gmatch("[^, ]+") do
        wzorce[#wzorce + 1] = "([%[ ,;(]" .. skrot .. "%.) (%S)"
    end
    local function zakresy(s) return (s:gsub("(%d)%-(%d)", "%1--%2")) end
    luatexbase.add_to_callback("process_input_buffer", function(wiersz)
        -- \cite[s. 12-14]{...} and (1820-1891)
        wiersz = wiersz:gsub("(\\cite%[)([^%]]*)", function(a, b) return a .. zakresy(b) end)
        wiersz = wiersz:gsub("([ (])(%d%d%d%d?)%-(%d%d%d%d?)([ ),;:.])", "%1%2--%3%4")
        -- s. 29-36 outside \cite
        wiersz = wiersz:gsub("([ (]p?[sp]%.[ ~])(%d+)%-(%d+)", "%1%2--%3")
        -- s. 41, tw. Talesa
        for _, wzorzec in ipairs(wzorce) do wiersz = wiersz:gsub(wzorzec, "%1~%2") end
        -- no dash at the start of a line; the hyphen of (Neuberga-)Pedoego stays inside
        wiersz = wiersz:gsub("([%a\128-\255,;]) (%-%-%-?) ([%a\128-\255])", "%1~%2 %3")
        wiersz = wiersz:gsub("([%a\128-\255,;]) (–) ([%a\128-\255])", "%1~%2 %3")
        wiersz = wiersz:gsub("(%l)%-%)(%u)", "%1\\mbox{-})%2")
        return wiersz
    end, "styl.poprawiajwiersze")
end
