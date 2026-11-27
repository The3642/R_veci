# ============================================================================
# 4ST110 - Uvod do programovani v R
# Cviceni 6: Data zvenku II - faktory, datum a cas, text
# ============================================================================
#
# JAK S TIMTO SKRIPTEM PRACOVAT
#
#  - Tam, kde je napsano  # >>>  je ukol pro vas - dopiste kod POD ten radek.
#  - Radek spustite klavesovou zkratkou  Ctrl + Enter  (Mac: Cmd + Enter).
#
# CO DNESKA UDELAME
#
#  Minule jste dostali data ze souboru do R. Dneska je ucesete:
#  z textovych sloupcu udelate KATEGORIE, z textu DATUM a nauci se
#  v textu hledat podle TVARU, ne podle presne hodnoty.
#
# ============================================================================


# 1. Faktory - kategorie misto textu ------------------------------------------

# Nactete data a ve sloupci je "Praha", "Brno", "Praha", "Ostrava".
# Pro R je to zatim jen text. Faktor z toho udela KATEGORIALNI promennou -
# R si zapamatuje seznam moznych hodnot (urovni, levels).

mesta <- c("Praha", "Brno", "Praha", "Ostrava", "Brno", "Praha")
f <- factor(mesta)

f
levels(f)     # jake urovne existuji
nlevels(f)    # kolik jich je
table(f)      # kolikrat se ktera vyskytuje

# >>> UKOL 1: Vytvorte vektor sesti oblibenych jidel (nektera se opakuji)
#     a preved'te ho na faktor. Vypiste urovne a jejich pocty.


# >>> UKOL 2: V jakem poradi jsou urovne serazene? Proc zrovna tak?


# 2. Kdyz na poradi urovni zalezi ---------------------------------------------

velikost <- c("velky", "maly", "stredni", "maly", "velky")

factor(velikost)            # abecedne - nahodou to vyslo rozumne

f_vel <- factor(velikost,
                levels = c("maly", "stredni", "velky"),
                ordered = TRUE)
f_vel
f_vel[1] > f_vel[2]         # u ordered faktoru se da porovnavat

# >>> UKOL 3: Vytvorte faktor znamek ("A","B","C","D","E","F") z vektoru
#     c("C","A","F","B","A") tak, aby slo rict, ze A je lepsi nez C.
#     Pak overte podminkou, ze prvni znamka je horsi nez druha.


# Uroven, ktera v datech neni, muze zustat prazdna:
table(factor(velikost, levels = c("maly", "stredni", "velky", "obri")))

droplevels(f_vel)           # naopak zahodi urovne bez pozorovani

# >>> UKOL 4: Vyrobte faktor, ktery ma jednu uroven navic (v datech chybejici),
#     vypiste table() a pak tu uroven zahod'te.


# 3. Past, na kterou se kazdy rok nekdo chyti ----------------------------------

# Faktor je uvnitr ulozeny jako CISLA - poradova cisla urovni.

roky <- factor(c("2024", "2019", "2026"))

as.numeric(roky)                  # POZOR: poradova cisla urovni, ne roky!
as.numeric(as.character(roky))    # takhle spravne

# >>> UKOL 5: Vytvorte faktor z vektoru c(30, 10, 20, 10) a zkuste z nej
#     udelat cisla obema zpusoby. Popiste v komentari, co se stalo.


# POZNAMKA: do R 4.0 delal read.csv() z kazdeho textoveho sloupce faktor
# automaticky. Proto je tahle past ve starsich navodech na kazdem rohu.
# Dnes uz to tak neni - faktor si vyrobite, az kdyz ho chcete.


# 4. Tabulky cetnosti ----------------------------------------------------------

table(mtcars$cyl)                              # absolutni cetnosti
prop.table(table(mtcars$cyl))                  # relativni (podily)
round(100 * prop.table(table(mtcars$cyl)), 1)  # v procentech

# Dve promenne = kontingencni tabulka
kt <- table(mtcars$cyl, mtcars$am)
kt
addmargins(kt)                 # dopocita soucty radku a sloupcu

prop.table(kt, margin = 1)     # podily PO RADCICH  (radek = 100 %)
prop.table(kt, margin = 2)     # podily PO SLOUPCICH

# >>> UKOL 6: Sestavte kontingencni tabulku iris$Species a toho, jestli je
#     Sepal.Length vetsi nez 5.5. Prevedte na procenta po radcich.


# >>> UKOL 7: Nez to spustite - co se zmeni, kdyz misto margin = 1
#     napisete margin = 2? Odpovezte a teprve pak overte.


# 5. Z cisla kategorie: cut() --------------------------------------------------

vek <- c(19, 34, 67, 25, 51, 78, 18)

skupina <- cut(vek,
               breaks = c(18, 25, 40, 65, Inf),
               labels = c("18-25", "26-40", "41-65", "66+"),
               right  = TRUE,           # interval (a, b]
               include.lowest = TRUE)   # aby 18 nevypadlo
table(skupina)

# POZOR: hodnota mimo zadane intervaly se tise zmeni na NA.
table(cut(vek, breaks = c(20, 40, 60)), useNA = "ifany")

# >>> UKOL 8: Rozdelte mtcars$mpg do tri kategorii podle spotreby,
#     hranice si zvolte sami a v komentari je zduvodnete.
#     Pak spocitejte, kolik aut je v kazde kategorii.


# >>> UKOL 9: Zkombinujte: vytvorte kontingencni tabulku vasich kategorii
#     spotreby a poctu valcu (mtcars$cyl).

# 6. Datum: z textu na datum ---------------------------------------------------

Sys.Date()     # dnesni datum
Sys.time()     # datum a cas

# Datum je uvnitr obycejne cislo - pocet dni od 1. 1. 1970:
as.numeric(Sys.Date())

d <- as.Date("2026-10-19")     # ISO tvar - staci takhle
class(d)

# Jakykoli jiny tvar MUSITE popsat argumentem format:
as.Date("19.10.2026", format = "%d.%m.%Y")
as.Date("10/19/2026", format = "%m/%d/%Y")

# Znacky: %d den, %m mesic cislem, %Y rok ctyrmistne, %y rok dvojmistne,
#         %B nazev mesice, %H hodina, %M minuta, %S vterina

# >>> UKOL 10: Preved'te na datum retezec s vasim datem narozeni
#     zapsany ve tvaru "d.m.rrrr".


# PAST: kdyz format neodpovida, R NESPADNE - vrati NA.
as.Date("19.10.2026")                         # NA (nebo chyba)
as.Date("19.10.2026", format = "%Y-%m-%d")    # NA - spatny format

# >>> UKOL 11: Vyrobte si NA touhle cestou zamerne a overte to funkci is.na().


# Datum zpatky na text:
format(d, "%d.%m.%Y")
format(d, "%Y")                 # POZOR, je to TEXT
as.numeric(format(d, "%Y"))     # takhle cislo

# >>> UKOL 12: Z dnesniho data vytisknete jen mesic, a to jako cislo.


# 7. Datum: rozdily, dny, posloupnosti -----------------------------------------

narozeni <- as.Date("2005-06-15")
Sys.Date() - narozeni                        # difftime ve dnech
as.numeric(Sys.Date() - narozeni)            # cislo
difftime(Sys.Date(), narozeni, units = "weeks")

weekdays(as.Date("2026-10-19"))              # nazev dne
months(as.Date("2026-10-19"))                # nazev mesice

seq(as.Date("2026-10-01"), as.Date("2026-10-31"), by = "day")
seq(as.Date("2026-09-21"), by = "week", length.out = 5)

# >>> UKOL 13: Spocitejte, kolik dni uplynulo od vaseho narozeni.
#     Pak kolik je to priblizne tydnu.


# >>> UKOL 14: Zjistete, na jaky den v tydnu pripada 1. leden 2027.


# >>> UKOL 15: Vyrobte vektor vsech pondelku v listopadu 2026.
# Hint: seq() s by = "week" a spravnym zacatkem.


# POZNAMKA: pro slozitejsi praci s datem a casem existuje balicek lubridate -
# ymd(), dmy(), year(), month(), day(). Dela totez pohodlneji.

# 8. Text do R a zpatky --------------------------------------------------------

# Data pro tuhle cast najdete ve slozce data/ vedle skriptu.
# fraze.txt  - kratke anglicke fraze, jedna na radek
# kontakty.txt - polostrukturovany vypis kontaktu (pouzijeme u regexu)

cesta <- "/data/"

fraze <- readLines(file.path(cesta, "fraze.txt"), encoding = "UTF-8")

# kontakty.txt pouzijeme dal u regularnich vyrazu
radky <- readLines(file.path(cesta, "kontakty.txt"), encoding = "UTF-8")
length(radky)
head(radky, 3)

length(fraze)
head(fraze, 3)

# print() vs cat(): print ukaze uvozovky a strukturu, cat vypise cisty text
print("prvni\tdruhy")
cat("prvni\tdruhy\n")

# writeLines() zapise vektor zpatky do souboru, jeden prvek na radek
# writeLines(fraze, "kopie.txt")


paste("Ahoj", "svete")         # spoji a da mezi to mezeru (sep = " ")
paste0("Ahoj", "svete")        # spoji bez mezery
paste("rok", 2026, sep = "-")  # oddelovac si urcite

# paste() je VEKTOROVE - pracuje po prvcich, stejne jako + u cisel:
mesta <- c("Praha", "Brno", "Ostrava")
paste("Mesto:", mesta)

# collapse slepi VYSLEDEK do jednoho retezce:
paste(mesta, collapse = ", ")

# sep vs collapse - tohle si studenti pletou nejcasteji:
paste(mesta, 1:3, sep = "-")                     # 3 prvky
paste(mesta, 1:3, sep = "-", collapse = " | ")   # 1 prvek
#   sep      = cim slepit ARGUMENTY dohromady (vodorovne)
#   collapse = cim slepit VYSLEDNY VEKTOR do jednoho retezce (svisle)

# >>> UKOL 16: Z vektoru  mesta  vyrobte jeden retezec
#     "Praha, Brno a Ostrava".  (Hint: potrebujete dva kroky.)


# sprintf() - sablona s "dirami". Navic ridi format cisel:
sprintf("Mesto %s ma %d obyvatel", "Brno", 380000)
sprintf("%.2f", pi)        # dve desetinna mista       -> "3.14"
sprintf("%8.2f", pi)       # sirka 8 znaku, doprava    -> "    3.14"
sprintf("%-8.2f|", pi)     # sirka 8 znaku, doleva
sprintf("%05d", 42)        # doplni nulami             -> "00042"
sprintf("%s ma %d let", c("Jan", "Eva"), c(21, 22))    # taky vektorove

# Nejcastejsi znacky:
#   %s  text      %d  cele cislo    %f  desetinne cislo
#   %e  vedecky zapis               %%  samotne procento

# formatC() dela podobnou vec a umi navic oddelovac tisicu:
formatC(1234567.891, format = "f", digits = 2, big.mark = " ")
formatC(42, width = 5, flag = "0")
formatC(c("a", "bb", "ccc"), width = 6, flag = "-")   # zarovnani textu doleva

# >>> UKOL 17: Vypiste vetu  "Prumerna trzba je 12 345,60 Kc."
#     Cislo 12345.6 musi byt zaokrouhlene na dve desetinna mista,
#     s mezerou jako oddelovacem tisicu a s CARKOU jako desetinnym znakem.
#     (Hint: formatC() + gsub() na zameny tecky za carku - gsub je v bodu 6.
#      Zatim si to muzete napsat i rucne a vratit se sem pozdeji.)



# 9. Velikost pismen, mezery, delka -------------------------------------------

toupper("Praha")
tolower("PRAHA")

# trimws() usekne bile znaky na zacatku a na konci (uvnitr necha):
trimws("   Praha   ")
trimws("   Praha   ", which = "left")
trimws("   Praha   ", which = "right")

# KLASICKA PAST: nchar() vs length()
slovo <- "statistika"
nchar(slovo)     # 10 - pocet ZNAKU v retezci
length(slovo)    #  1 - pocet PRVKU vektoru (je tam jedno slovo)

vektor <- c("ano", "ne", "mozna")
nchar(vektor)    # 3 2 5  - po prvcich
length(vektor)   # 3

# Pravidlo: length() se pta "kolik je toho", nchar() "jak je to dlouhe".

# >>> UKOL 18: Ve vektoru  fraze  najdete nejdelsi frazi.
#     (Hint: nchar() + which.max() a pak indexace.)


# substr() vybira znaky podle pozice, obe meze vcetne:
substr("statistika", 1, 4)
substr(vektor, 1, 2)          # vektorove

# substr() umi i PREPSAT cast retezce:
s <- "statistika"
substr(s, 1, 1) <- "S"
s

# substring() umi vic zacatku najednou (substr jen jeden):
substring("statistika", 1:3, 3:5)

# >>> UKOL 19: Z kazde fraze vytahnete prvni znak a spoctete,
#     kolik frazi zacina na "A" (velke).



# 10. Rozdeleni a slepeni ------------------------------------------------------

# strsplit() rozdeli retezec podle oddelovace. POZOR - vraci LIST:
strsplit("Praha;Brno;Ostrava", ";")
strsplit("Praha;Brno;Ostrava", ";")[[1]]    # proto to [[1]]

veta  <- "R je jazyk pro praci s daty"
slova <- strsplit(veta, " ")[[1]]
slova
length(slova)

# Rozdeleni na jednotlive znaky: oddelovac je PRAZDNY retezec
znaky <- strsplit("Praha", "")[[1]]
znaky

# A ted klasika: obraceni retezce = rozdelit, otocit, slepit
paste(rev(znaky), collapse = "")

# >>> UKOL 20: Napiste vyraz, ktery obrati retezec "regularni vyraz".


# >>> UKOL 21: Spoctete, kolik slov ma kazda fraze ze souboru fraze.txt.
#     (Hint: strsplit(fraze, " ") vrati list, lengths() vrati delky
#      jeho prvku. Funkce lengths() - s "s" na konci - je presne na tohle.)



# 11. Hledani v textu ----------------------------------------------------------

fraze <- readLines(file.path("data", "fraze.txt"), encoding = "UTF-8")
length(fraze)
head(fraze, 3)

# grepl() = "grep logical" -> TRUE/FALSE pro kazdy prvek
grepl("data", fraze)
sum(grepl("data", fraze))
fraze[grepl("data", fraze)]
# grep() vraci POZICE; s value = TRUE rovnou hodnoty
grep("data", fraze)
grep("data", fraze, value = TRUE)

# ignore.case = TRUE - nezalezi na velikosti pismen
grep("data", fraze, value = TRUE, ignore.case = TRUE)

# invert = TRUE - ktere prvky vzor NEsplnuji
head(grep("data", fraze, value = TRUE, invert = TRUE, ignore.case = TRUE), 3)

# startsWith() / endsWith() - kdyz staci zacatek nebo konec.
# Nejsou to regularni vyrazy, jsou jednodussi a rychlejsi.
sum(startsWith(fraze, "The"))
sum(endsWith(fraze, "."))

# >>> UKOL 22: Kolik frazi obsahuje slovo "code"? Vypiste je.


# >>> UKOL 23: Kolik frazi konci otaznikem? Vypiste je.



# 12. Nahrazovani: sub vs gsub -------------------------------------------------

sub("a",  "-", "banan")    # nahradi PRVNI vyskyt   -> "b-nan"
gsub("a", "-", "banan")    # nahradi VSECHNY        -> "b-n-n"
#  g = global. Kdyz vam nahrada "nefunguje na vsechno", pouzili jste sub().

# Odstraneni = nahrazeni prazdnym retezcem:
gsub(" ", "", "1 234 567")
as.numeric(gsub(" ", "", "1 234 567"))

# Ceske cislo z Excelu "1 234,56" na cislo:
x <- "1 234,56"
as.numeric(gsub(",", ".", gsub(" ", "", x)))

# >>> UKOL 24: V prvnim DATOVEM radku souboru kontakty.txt (tedy
#      radky[3] - prvni dva radky jsou komentar) nahradte vsechny
#      stredniky svislitkem "|". Pak totez, ale jen ten prvni strednik.



# 13. Regularni vyrazy od nuly -------------------------------------------------

# Regularni vyraz (regex) je POPIS TVARU textu, ne konkretni text.
# Misto "najdi slovo Praha" rikate "najdi peti- az sestimistne cislo"
# nebo "najdi neco, co vypada jako e-mail".
#
# METAZNAKY - znaky, ktere NEznamenaji samy sebe:
#
#   .        libovolny jeden znak
#   ^        zacatek retezce
#   $        konec retezce
#   |        nebo
#   ( )      skupina
#   [ ]      trida znaku
#   * + ? {} kvantifikatory (kolikrat)
#   \        escapovani (rusi zvlastni vyznam)

test <- c("kocka", "kocour", "kos", "kolo", "skok")

grepl("ko", test)          # obsahuje "ko" kdekoliv
grepl("^ko", test)         # ZACINA na "ko"
grepl("o$", test)          # KONCI na "o"
grepl("^k.s$", test)       # presne: k, libovolny znak, s - a nic vic
grepl("kocka|kolo", test)  # kocka NEBO kolo

# TRIDY ZNAKU - hranate zavorky znamenaji "JEDEN znak z teto mnoziny":
grepl("[aeiou]", test)     # obsahuje samohlasku
grepl("^[ks]", test)       # zacina na k nebo s
grepl("[a-z]", test)       # obsahuje pismeno a az z
grepl("[0-9]", test)       # obsahuje cislici
grepl("[^aeiou]$", test)   # NEkonci samohlaskou
#  POZOR: striska ^ UVNITR hranatych zavorek znamena NEGACI.
#         Mimo ne znamena zacatek retezce. Dva ruzne vyznamy tehoz znaku.

# ZKRATKY pro casto pouzivane tridy. V R se pisou se DVEMA lomitky:
#   \\d  cislice                 \\D  cokoliv krome cislice
#   \\w  pismeno, cislice, _     \\W  opak
#   \\s  bily znak (mezera, tab) \\S  opak
#   \\b  hranice slova

grepl("\\d", c("abc", "a1c"))
gsub("\\d", "#", "telefon 603 123 456")
gsub("\\s+", " ", "moc     mezer      tady")     # sjednoceni mezer

# PROC DVE ZPETNA LOMITKA?
# Regularni vyraz pro cislici je  \d . Jenze zpetne lomitko ma svuj vlastni
# vyznam uz v RETEZCI ( "\n" = novy radek, "\t" = tabulator ). Aby se do
# retezce dostalo skutecne zpetne lomitko, musi se zdvojit.
cat("\\d", "\n")      # cat ukaze, co v retezci OPRAVDU je -> \d
nchar("\\d")          # 2 znaky, ne tri
# print("\\d")        # print ukaze zdrojovy zapis -> "\\d". Matouci, ale logicke.

# KVANTIFIKATORY - kolikrat se ma predchozi kus opakovat:
#   *       0 az mnohokrat
#   +       1 az mnohokrat
#   ?       0 nebo 1 (tedy "nepovinne")
#   {n}     presne n-krat
#   {n,}    aspon n-krat
#   {n,m}   n az m krat

grepl("^\\d{5}$", c("11000", "1100", "110000"))
grepl("^ab+a$", c("aba", "abba", "abbba", "aa"))
grepl("^colou?r$", c("color", "colour", "colouur"))

# SKUPINY - kulate zavorky drzi kus vyrazu pohromade:
grepl("^(ab)+$", c("ab", "abab", "aba"))

# ... a pri nahrazovani se na ne da odkazat pres \\1, \\2, ...
sub("^(\\w+) (\\w+)$", "\\2 \\1", "Jan Novak")     # prohodi dve slova

# ESCAPOVANI - kdyz chcete metaznak DOSLOVA, dejte pred nej \\ :
grepl(".",   c("a.b", "ab"))     # tecka = libovolny znak -> oboji TRUE
grepl("\\.", c("a.b", "ab"))     # skutecna tecka         -> TRUE FALSE
gsub("\\$", "", "$1000")

# Nebo rovnou rekneme "ber to doslova" argumentem fixed = TRUE:
grepl(".", c("a.b", "ab"), fixed = TRUE)
# fixed = TRUE je rychlejsi a bezpecnejsi, kdyz zadny regex nepotrebujete.

# >>> UKOL 25: Z vektoru  test  vyberte slova, ktera maji presne 3 znaky.
#      Pouzijte regularni vyraz (ne nchar).


# >>> UKOL 26: Napiste vyraz, ktery ve  fraze  najde vsechny fraze
#      zacinajici clenem "A " nebo "The ".


# >>> UKOL 27: Ve vektoru  c("2026-10-26", "26.10.2026", "26/10/2026")
#      najdete ty prvky, ktere maji tvar  rrrr-mm-dd .



# 14. Prakticky: validace ceskych udaju ----------------------------------------

# a) E-MAIL - zjednodusene, ale v praxi to staci:
vzor_email <- "^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
maily <- c("jan.novak@vse.cz", "eva@seznam.cz", "petr.svoboda(at)gmail.com",
           "bez.zavinace.email.cz", "dva@@vse.cz", "kratka@a.b")
grepl(vzor_email, maily)
# Cti to zleva doprava: "jeden a vic povolenych znaku, zavinac, jeden a vic
# povolenych znaku, tecka, aspon dve pismena - a nic navic."

# b) PSC - tri cislice, nepovinna mezera, dve cislice:
vzor_psc <- "^\\d{3} ?\\d{2}$"
grepl(vzor_psc, c("110 00", "11000", "1100", "110-00", "110 000"))

# c) TELEFON - ceske cislo, nepovinna predvolba, nepovinne mezery:
vzor_tel <- "^(\\+420 ?)?\\d{3} ?\\d{3} ?\\d{3}$"
grepl(vzor_tel, c("+420 603 123 456", "603123456", "603 123 456",
                  "+420 602 12 34", "00420 777 888 999"))

# d) ICO - presne osm cislic:
grepl("^\\d{8}$", c("25596641", "2559664", "255966412"))

# e) RODNE CISLO - POZOR: kontrolujeme JEN TVAR, ne platnost.
#    Tvar: 6 cislic, lomitko, 3 nebo 4 cislice.
vzor_rc <- "^\\d{6}/\\d{3,4}$"
grepl(vzor_rc, c("905612/1234", "9056121234", "905612/123", "90561/1234"))
#    Skutecna kontrola RC zahrnuje platne datum a delitelnost 11 - to
#    regularnim vyrazem NEUDELATE. Regex overuje tvar, ne smysl.
#    A hlavne: rodne cislo je osobni udaj, nepracujte s nim zbytecne.

# >>> UKOL 28: Napiste vyraz, ktery overi tvar ceske SPZ ve tvaru
#      "1AB 2345" (cislice, dve velka pismena, mezera, ctyri cislice).



# 15. Extrakce: regexpr, gregexpr, regmatches ----------------------------------

kontakty <- readLines(file.path("data", "kontakty.txt"), encoding = "UTF-8")

# Prvni dva radky jsou komentar - pryc s nimi:
kontakty <- kontakty[!startsWith(kontakty, "#")]
length(kontakty)

# grepl/grep rekne JESTLI tam neco je. Kdyz chcete vedet CO tam je,
# potrebujete dvojici regexpr() + regmatches().

vzor_email2 <- "[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"

poz <- regexpr(vzor_email2, kontakty)   # pozice prvniho vyskytu, -1 = nenalezeno
head(poz, 5)

maily_v_souboru <- regmatches(kontakty, poz)   # radky bez shody proste vypadnou
length(maily_v_souboru)
head(maily_v_souboru, 5)

# gregexpr() ("global") najde VSECHNY vyskyty. Vraci list, proto [[1]]:
prvni <- kontakty[1]
prvni
regmatches(prvni, gregexpr("\\d+", prvni))[[1]]     # vsechna cisla v radku

# Radky, kde platny e-mail NENI - tedy vadne zaznamy:
writeLines(grep(vzor_email2, kontakty, value = TRUE, invert = TRUE))

# >>> UKOL 29: Vytahnete ze vsech radku kontaktu PSC.
#      Pozor - naivni vzor  "\\d{3} ?\\d{2}"  chytne i kus telefonniho
#      cisla. Zkuste vzor ukotvit tak, aby chytal jen PSC.
#      (Hint: PSC je az za poslednim strednikem, pred nazvem mesta.)


# >>> UKOL 30: Kolik radku v souboru patri firme? (Firemni radky zacinaji
#      slovem "Firma:".)  Vytahnete z nich ICO.


# >>> UKOL 31: Vytahnete z kontaktu prijmeni (prvni slovo radku)
#      a zjistete, kolik prijmeni konci na "ova".



# 16. stringr - pohodlnejsi vrstva --------------------------------------------

library(stringr)

# Vsechno vyse jde napsat i takhle. Vysledky jsou stejne, zapis prijemnejsi:

str_detect(fraze, "code")            # ~ grepl()
str_subset(fraze, "code")            # ~ grep(value = TRUE)
str_count(fraze, "e")                # kolikrat se vzor vyskytuje
str_replace("banan",  "a", "-")      # ~ sub()
str_replace_all("banan", "a", "-")   # ~ gsub()
str_extract(kontakty, vzor_email2)   # ~ regexpr + regmatches, ale vraci i NA
str_extract_all(prvni, "\\d+")       # ~ gregexpr + regmatches, vraci list
str_split("a;b;c", ";")              # ~ strsplit()
str_length(c("ano", "mozna"))        # ~ nchar()
str_sub("statistika", 1, 4)          # ~ substr()
str_sub("statistika", -4)            # ... a umi i zaporne pozice od konce
str_trim("   Praha   ")              # ~ trimws()
str_pad("42", width = 5, pad = "0")  # ~ formatC(flag = "0")
str_to_upper("praha")                # ~ toupper()
str_c("a", "b", sep = "-")           # ~ paste()

# PROC STRINGR:
#  1. Vsechny funkce se jmenuji  str_neco  -> naseptavac v RStudiu je najde.
#  2. Poradi argumentu je VZDY  (text, vzor) . V base R se to strida bez systemu:
#       grepl(vzor, text)   ale   substr(text, 1, 4)
#     Tohle je nejcastejsi zdroj chyb u zacatecniku.
#  3. Kdyz vzor nenajde, vraci NA (ne prazdny vektor) - delka vysledku
#     odpovida delce vstupu, takze se to da rovnou dat do sloupce tabulky.
#
# ALE: base R musite umet taky. V cizim kodu ho potkate porad a u zkousky
# se nemuzete spolehnout, ze bude stringr nainstalovany.

# >>> UKOL 32: Prepiste pomoci stringr ulohu 8 (fraze obsahujici "code").


# >>> UKOL 33: Pomoci str_extract() vytahnete z kazdeho radku kontaktu
#      telefonni cislo. Kolik radku telefon nema?



# 17. Co si odnest ------------------------------------------------------------

# - readLines() cte text po radcich, writeLines() ho zapisuje.
#   print() ukazuje ulozeny tvar, cat() tiskne pro cloveka.
# - paste/paste0 sklada, sep spojuje argumenty, collapse slepi vysledek.
# - sprintf()/formatC() kdyz zalezi na formatu cisla.
# - nchar() = delka retezce, length() = pocet prvku. Nezamenovat.
# - strsplit() vraci LIST -> [[1]].
# - grepl (TRUE/FALSE), grep (pozice / value = TRUE), sub (prvni),
#   gsub (vsechny).
# - Regex je popis tvaru. Metaznaky . ^ $ | ( ) [ ] * + ? { }
#   Zkratky \\d \\w \\s, negace velkym pismenem.
# - V R se zpetne lomitko ZDVOJUJE.
# - fixed = TRUE kdyz zadny regex nechcete, ignore.case = TRUE na velikost.
# - regexpr + regmatches kdyz chcete shodu VYTAHNOUT.
# - stringr = totez pohodlneji a s konzistentnim poradim argumentu.
# - [a-z] neni "pismeno". Ceske znaky resi [[:alpha:]] nebo vyjmenovani.
#
