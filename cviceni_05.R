# ============================================================================
# 4ST110 - Uvod do programovani v R
# Cviceni 5: Data zvenku I - od Excelu do R
# ============================================================================
#
# JAK S TIMTO SKRIPTEM PRACOVAT
#
#  - Tenhle soubor si ulozte do sve slozky pro predmet a pracujte primo v nem.
#  - Tam, kde je napsano  # >>>  je ukol pro vas - dopiste kod POD ten radek.
#  - Radek spustite klavesovou zkratkou  Ctrl + Enter  (Mac: Cmd + Enter).
#
# CO DNESKA UDELAME
#
#  Tri tydny jsme pracovali s daty, ktera uz v R byla. Dneska si data
#  VYROBITE SAMI v Excelu, ulozite je ctyrmi ruznymi zpusoby a vsechny
#  ctyri varianty nactete do R. Uvidite na vlastnich datech, proc se
#  ceske CSV z Excelu tak casto rozsype - a jak se to opravuje.
#
# CO POTREBUJETE
#  - Excel (nebo LibreOffice Calc)
#  - slozku pro predmet a v ni podslozku  data/
#  - balicky readxl a writexl (nainstalujeme si je spolecne v bodu 4)
#
#  Kdyby vam Excel nefungoval: ve slozce  data/  jsou vsechny ctyri soubory
#  uz hotove pod jmeny kavarny_win1250.csv, kavarny_utf8.csv, kavarny.txt
#  a kavarny.xlsx. Pouzijte je a pokracujte od bodu 3.
#
#
# ============================================================================


# 1. Vlastni data v Excelu ----------------------------------------------------

# Tenhle bod se nedela v R. Otevrete Excel a natukejte do noveho sesitu
# tabulku o 15 radcich a 5 sloupcich. Prvni radek jsou NAZVY SLOUPCU -
# pisou se BEZ DIAKRITIKY a BEZ MEZER (v R se s nimi pak pracuje lip):
#
#   nazev | mesto | cena_espresso | hodnoceni | datum_navstevy
#
#   nazev           - text S DIAKRITIKOU, napr.  Kavárna U Lípy
#   mesto           - text, mesta se opakuji, napr.  Praha
#   cena_espresso   - cislo s desetinnym mistem, napr.  62,50
#   hodnoceni       - cislo s desetinnym mistem, 1 az 5, napr.  4,5
#   datum_navstevy  - datum, napr.  12.01.2026
#
# Presna data, ktera mate opsat, jsou v README_student.md. Jsou to vymyslene
# kavarny. Muzete si vymyslet i vlastni, ale pak vam nebudou sedet vysledky
# na tomhle skriptu - pro dnesek opisujte.
#
# JEDNU BUNKU NECHTE ZAMERNE PRAZDNOU: hodnoceni u 7. radku (Café Ptáček).
# Chybejici hodnoty jsou v realnych datech vzdycky a chceme vedet,
# co s nimi R udela.
#
# Sesit ulozte do slozky  data/  ve sve slozce pro predmet.


# 2. Ctyri zpusoby ulozeni ze stejneho Excelu ---------------------------------

# Soubor -> Ulozit jako (File -> Save As), dole se vybira TYP SOUBORU.
# Ulozte TUTEZ tabulku ctyrikrat, pokazde jinak:
#
#  (a) "CSV (oddeleny strednikem) (*.csv)"       [EN: CSV (Comma delimited)]
#      -> ulozte jako  kavarny_win1250.csv
#      Textovy soubor. V ceske verzi Excelu oddeluje sloupce STREDNIK
#      a desetinna mista CARKA. Ulozi se v kodovani Windows-1250.
#
#  (b) "CSV UTF-8 (oddeleny carkami) (*.csv)"    [EN: CSV UTF-8]
#      -> ulozte jako  kavarny_utf8.csv
#      POZOR NA NAZEV TE POLOZKY: i kdyz se jmenuje "oddeleny carkami",
#      na ceskych Windows oddeluje taky STREDNIKEM (bere to z nastaveni
#      systemu, ne z nazvu polozky). Lisi se jen kodovani - UTF-8.
#
#  (c) "Text (oddeleny tabulatory) (*.txt)"      [EN: Text (Tab delimited)]
#      -> ulozte jako  kavarny.txt
#      Sloupce oddeluje TABULATOR. Kodovani zase Windows-1250.
#
#  (d) "Sesit aplikace Excel (*.xlsx)"           [EN: Excel Workbook]
#      -> ulozte jako  kavarny.xlsx
#      Binarni format. Neni to text, v poznamkovem bloku ho neotevrete.
#
# Excel se u variant (a) az (c) zepta, jestli chcete opravdu ulozit jen
# aktivni list a ztratit formatovani. Ano, chcete.
#
# Az to budete mit, otevrete si (a), (b) i (c) v Poznamkovem bloku
# (Notepad) nebo primo v RStudiu - Files -> kliknout -> View File.
# Podivejte se, jak vypadaji zevnitr. Tohle je ta nejdulezitejsi vec:
# CSV NENI tabulka, je to TEXT s oddelovaci.


# 3. Kde vlastne R hleda soubory ----------------------------------------------

# Pracovni adresar = slozka, ve ktere R zacina hledat, kdyz mu date
# cestu bez disku a bez lomitka na zacatku.

getwd()             # kde jsem ted

# setwd("C:/Users/jmeno/Documents/4ST110")   # takhle se to da prepnout rucne

# JENZE: setwd() s absolutni cestou je nejrychlejsi zpusob, jak vyrobit
# skript, ktery funguje jen na vasem pocitaci. Az ho odevzdate, vyucujicimu
# spadne na prvnim radku.
#
# SPRAVNE RESENI: RStudio PROJEKT (soubor .Rproj).
#   File -> New Project -> Existing Directory -> vyberte slozku predmetu
# Projekt nastavi pracovni adresar sam a vsechny cesty pak pisete
# RELATIVNE k nemu:
#     "data/kavarny_utf8.csv"          <- funguje u vas i u me
#     "C:/Users/jmeno/data/..."        <- funguje jen u vas

# Co je ve slozce:
list.files()                               # obsah pracovniho adresare
list.files("data")                         # obsah podslozky data
list.files("data", pattern = "\\.csv$")    # jen soubory koncici na .csv

# Cesty skladejte funkci file.path() - ta da lomitka spravne
# na Windows i na Macu:
file.path("data", "kavarny_utf8.csv")

cesta <- file.path("data", "kavarny_utf8.csv")
file.exists(cesta)     # TRUE = soubor tam je. Kdyz FALSE, neresite kodovani,
                       # resite spatnou cestu.

# Dalsi uzitecne funkce na cesty:
basename(cesta)        # jen jmeno souboru
dirname(cesta)         # jen slozka
file.size(cesta)       # velikost v bajtech

# POZOR NA ZPETNA LOMITKA. Kdyz zkopirujete cestu z Pruzkumnika Windows,
# dostanete  "C:\Users\jmeno\data"  a R spadne s
#   Error: '\U' used without hex digits in character string
# Reseni: lomitka otocit na  /  nebo zdvojit na  \\ .

# >>> UKOL 1: Zjistete svuj pracovni adresar, vypiste vsechny soubory
#     ve slozce  data  a overte pres file.exists(), ze tam jsou
#     vsechny ctyri vase soubory.

list.files("D:\\škola\\R program")
list.files("data")
file.exists("data")

length(list.files("data")) == 5


# 4. Balicky: jak se R rozsiruje ----------------------------------------------

# Vsechno, co jsme zatim delali, umi R samo - tomu se rika "base R".
# Cist Excel ale base R neumi. Na to potrebujeme BALICEK.
#
# Balicek = hotova sada funkci, kterou nekdo napsal a dal k dispozici.
# Na CRANu (oficialni sklad balicku) jich je pres 20 000.

# INSTALACE - jednou za zivot daneho pocitace:
 install.packages("readxl")
 install.packages(c("readxl", "writexl"))    # vic najednou

# NACTENI - v KAZDE nove relaci R znovu:
library(readxl)
library(writexl)

# Rozdil, ktery si zapamatujte:
#   install.packages()  stahne balicek na disk        (jednou)
#   library()           zpristupni ho v teto relaci   (pokazde)
#
# Nejcastejsi chyba zacatecnika:
#   Error in read_excel(...) : could not find function "read_excel"
# = balicek je nainstalovany, ale zapomneli jste library().

# Jde to i bez library(), s dvojtou dvojteckou. Pouziva se, kdyz chcete
# z balicku jednu jedinou funkci:
# readxl::read_excel("...")

# Co o balicku zjistite:
 help(package = "readxl")   # seznam vsech funkci balicku
 vignette(package = "readxl")    # seznam "vinet" = navodu od autora
 vignette("cell-and-column-types", package = "readxl")   # konkretni navod
 citation("readxl")              # jak ho citovat v bakalarce
 packageVersion("readxl")        # jaka verze je nainstalovana

# JAK SI BALICEK NAJIT
#
# Nikdo nezna ani procento z tech 20 000 balicku. Praktickou dovednosti
# neni "znat balicky", ale umet najit ten spravny. Kde hledat:
#
#  - CRAN Task Views - https://cran.r-project.org/web/views/
#    Tematicke rozcestniky ("Econometrics", "TimeSeries", "Spatial", ...),
#    kde nekdo z komunity vybral a okomentoval, co za co stoji.
#    Tohle je nejlepsi vychozi bod.
#  - https://www.rdocumentation.org/  - fulltext pres dokumentaci vsech balicku
#  - https://rseek.org/               - Google omezeny na R-ove zdroje
#  - Stack Overflow, tag [r]          - kdyz hledate reseni konkretniho problemu
#
# Pri vyberu se divejte na: kdy vysla posledni verze, jestli ma vinety,
# kolik ma zaviselosti a jestli je u nej odkaz na GitHub s vyresenymi issues.
# Balicek, ktery se dva roky neaktualizoval, radeji nechte byt.

# >>> UKOL 2: Zjistete, jakou verzi balicku readxl mate nainstalovanou,
#     a vypiste seznam jeho vinet.

packageVersion("readxl")
packageVersion("writexl")

vignette(package = "readxl")
vignette(package = "writexl")



# >>> UKOL 3: Najdete na CRAN Task Views rozcestnik, ktery by vam pomohl,
#     kdybyste meli delat casove rady. Jak se jmenuje? Napiste ho do
#     komentare. (Odpoved nehledejte v R, ale v prohlizeci.)


               #TimeSeries


# 5. Import: nejdriv se podivejte, co v souboru je ----------------------------

# Nejcastejsi chyba pri importu: student strelil read.csv() a divi se.
# Nejdriv se VZDYCKY podivejte na prvni radky souboru.

readLines(file.path("data", "kavarny_win1250.csv"), n = 3)


# readLines() cte soubor jako obycejny text, radek po radku. Nedostanete
# tabulku, dostanete vektor retezcu. Presne to chceme - chceme videt,
# co tam opravdu je.
#
# Co z toho poznate:
#   - oddelovac sloupcu je STREDNIK
#   - desetinny oddelovac je CARKA
#   - prvni radek jsou nazvy sloupcu
#   - diakritika je rozsypana -> soubor NENI v UTF-8 (k tomu bod 6)


# 5a. read.csv2 - "evropska" varianta

# read.csv2() je zkratka pro "strednik + desetinna carka". Dvojka NEZNAMENA
# "verze 2", znamena EVROPSKOU variantu.
kavarny <- read.csv2(file.path("data", "kavarny_win1250.csv"),
                     fileEncoding = "windows-1250")

str(kavarny)
head(kavarny)

# Tri funkce, jedna tabulka rozdilu:
#
#   funkce          oddelovac        desetinny znak
#   read.csv()      carka            tecka
#   read.csv2()     strednik         carka
#   read.table()    jak si reknete   jak si reknete
#
# Zkuste na nas cesky soubor pustit read.csv() - tedy tu spatnou.
# Odkomentujte a spustte:
read.csv(file.path("data", "kavarny_win1250.csv"),
          fileEncoding = "windows-1250")

# -> Error in read.table(...) : more columns than column names
#
# Prectete si tu hlasku poradne, je vzorova. Hlavicka souboru zadnou
# carku neobsahuje, takze read.csv() usoudil, ze je tam JEDEN sloupec.
# Datove radky ale carky maji - jsou to desetinne carky u cen. Takze
# v datech "je vic sloupcu nez nazvu sloupcu". R udelalo presne to,
# co mu bylo receno.


# 5b. read.table - vsechno si nastavim sam

kavarny2 <- read.table(file.path("data", "kavarny_win1250.csv"),
                       sep = ";",
                       dec = ",",
                       header = TRUE,
                       stringsAsFactors = FALSE,
                       na.strings = c("", "NA", "N/A"),
                       fileEncoding = "windows-1250")
str(kavarny2)

# Nejdulezitejsi argumenty (plati pro vsechny tri funkce):
#   sep              - oddelovac sloupcu (";", ",", "\t")
#   dec              - desetinny oddelovac ("," nebo ".")
#   header           - TRUE = prvni radek jsou nazvy sloupcu
#   stringsAsFactors - TRUE = text se prevede na faktory
#                      (od R 4.0 je vychozi FALSE; starsi navody tvrdi opak)
#   na.strings       - jake texty se maji chapat jako NA
#   fileEncoding     - v jakem kodovani JE SOUBOR NA DISKU
#   skip             - kolik radku na zacatku preskocit
#   nrows            - kolik radku nacist (hodi se u velkych souboru)

# >>> UKOL 4: Nactete  kavarny_win1250.csv  ZNOVU, ale bez argumentu dec.
#     Jakeho typu bude sloupec cena_espresso a proc? Zkuste z nej
#     spocitat prumer.

read.table(file.path("data", "kavarny_win1250.csv"),
           sep = ";",
           header =  TRUE, 
           stringsAsFactors = FALSE,
           na.strings = c("", "NA", "N/A"),
           fileEncoding = "windows-1250")


str(read.table(file.path("data", "kavarny_win1250.csv"),
               sep = ";",
               header =  TRUE, 
               stringsAsFactors = FALSE,
               na.strings = c("", "NA", "N/A"),
               fileEncoding = "windows-1250"))

mean((read.table(file.path("data", "kavarny_win1250.csv"),
                 sep = ";",
                 header =  TRUE, 
                 stringsAsFactors = FALSE,
                 na.strings = c("", "NA", "N/A"),
                 fileEncoding = "windows-1250"))[, 3])



# 5c. Druhe CSV - to v UTF-8

readLines(file.path("data", "kavarny_utf8.csv"), n = 3)
# Diakritika je v poradku (kdyz mate RStudio v UTF-8), oddelovac je zase
# strednik. Uplne na zacatku prvniho radku je ale neviditelna znacka BOM,
# kterou tam dava Excel.

utf <- read.csv2(file.path("data", "kavarny_utf8.csv"),
                 fileEncoding = "UTF-8-BOM")
str(utf)
names(utf)[1]      # "nazev"
# Kdyz BOM neosetrite, muze se prvni sloupec jmenovat  ï..nazev  nebo
# X...nazev  a vy budete hodinu hledat, proc  utf$nazev  vraci NULL.
# Na Windows se to stava spolehlive.


# 5d. Textovy soubor s tabulatorem

readLines(file.path("data", "kavarny.txt"), n = 3)

txt <- read.table(file.path("data", "kavarny.txt"),
                  sep = "\t", dec = ",", header = TRUE,
                  na.strings = c("", "NA"),
                  fileEncoding = "windows-1250")
str(txt)

# Pozor: "\t" je zapis tabulatoru. Jedno zpetne lomitko, ne dve.


# 5e. Excel

# Excel je jediny z nasich ctyr formatu, ktery si pamatuje TYPY.
# Neresi se u nej ani oddelovac, ani desetinny znak, ani kodovani.

excel_sheets(file.path("data", "kavarny.xlsx"))     # jake ma soubor listy

xl <- read_excel(file.path("data", "kavarny.xlsx"))
str(xl)

# Konkretni list - podle jmena nebo podle cisla:
# read_excel("data/kavarny.xlsx", sheet = "kavarny")
# read_excel("data/kavarny.xlsx", sheet = 1)

# Dalsi uzitecne argumenty: range = "A1:E16", skip, col_names, na

# read_excel() vraci "tibble" - modernejsi variantu data.frame.
# Chova se skoro stejne; kdyz chcete klasicky data.frame:
xl <- as.data.frame(xl)
class(xl)

# VSIMNETE SI SLOUPCE S DATEM:
class(kavarny$datum_navstevy)    # "character" - z CSV je to TEXT
class(xl$datum_navstevy)         # z Excelu je to datum/cas

# Tohle je hlavni rozdil mezi CSV a Excelem: CSV je hloupy text, ktery
# si typy nepamatuje. Jak se z textu udela datum, je nasledujici cviceni.

# >>> UKOL 5: Nactete vsechny ctyri sve soubory do ctyr ruznych objektu
#     a u kazdeho vypiste  dim()  a  sapply(x, class) .
#     Ktere dva se lisi a cim?


# >>> UKOL 6: Ve vsech ctyrech tabulkach spoctete prumernou cenu espressa
#     a prumerne hodnoceni. Pozor na chybejici hodnotu.


# 6. Kodovani a ceska diakritika ----------------------------------------------

# Tohle je jadro dnesni hodiny a nejcastejsi realny problem pri praci
# s ceskymi daty.
#
# Kodovani = predpis, jakym cislum odpovidaji jaka pismena.
#   UTF-8         - dnesni standard, umi vsechny jazyky. Pouzivejte ho.
#   Windows-1250  - stare kodovani z ceskych Windows. Porad se s nim potkate
#                   (exporty z Excelu, ze starsich systemu, ze statni spravy).
#
# Kdyz soubor prectete se SPATNYM kodovanim, NESPADNE TO. Jen misto
# ceskych znaku uvidite rozsypany caj.

# Cesky soubor nacteny "naslepo", bez fileEncoding:
naslepo <- read.csv2(file.path("data", "kavarny_win1250.csv"))
head(naslepo$nazev, 5)

# A ted spravne - reknete R, v cem soubor je:
dobre <- read.csv2(file.path("data", "kavarny_win1250.csv"),
                   fileEncoding = "windows-1250")
head(dobre$nazev, 5)

# Data nejsou poskozena. Jen jste je cetli spatnym klicem.

# Rozdil mezi encoding a fileEncoding (mate to v napovede ?read.table):
#   fileEncoding - v jakem kodovani JE SOUBOR NA DISKU   <- tohle chcete
#   encoding     - jak se maji OZNACIT nactene retezce

# Co delat, kdyz nevite, v cem soubor je:
#  1. Zkuste UTF-8. Dnes je to spravne v 90 % pripadu.
#  2. Kdyz je vysledek rozsypany, zkuste "windows-1250".
#  3. V RStudiu: File -> Reopen with Encoding - da se to proklikat.
#  4. Programove: validUTF8() rekne, jestli je retezec platny UTF-8.
all(validUTF8(readLines(file.path("data", "kavarny_utf8.csv"), n = 5)))
all(validUTF8(readLines(file.path("data", "kavarny_win1250.csv"), n = 5)))

# Prevod existujiciho textu mezi kodovanimi - iconv():
x <- "Plzeň"
Encoding(x)                                    # v cem ho R drzi
iconv(x, from = "UTF-8", to = "windows-1250")  # prevod
iconv("Plzeň", from = "UTF-8", to = "ASCII//TRANSLIT")   # bez diakritiky

# NASTAVENI RSTUDIA - udelejte to hned, jednou provzdy:
#   Tools -> Global Options -> Code -> Saving
#   -> Default text encoding: UTF-8

# >>> UKOL 7: Nactete  kavarny_utf8.csv  ZAMERNE s fileEncoding =
#     "windows-1250". Co se stane s nazvy kavaren? Vypiste prvnich pet
#     a poznamenejte si vysledek do komentare.


# >>> UKOL 8: Z tabulky  dobre  spoctete, kolik kavaren je v kazdem meste.
#     (Hint: table() na sloupci mesto.) Funguji ceske nazvy mest spravne?


# 7. Export: z R ven ----------------------------------------------------------

# Nejdriv slozku, kam budeme ukladat:
if (!dir.exists("vystup")) dir.create("vystup")

# CSV s ceskym nastavenim - tohle otevre cesky Excel spravne:
write.csv2(dobre, file.path("vystup", "kavarny_cz.csv"), row.names = FALSE)

# CSV s anglickym nastavenim (carka + tecka):
write.csv(dobre, file.path("vystup", "kavarny_en.csv"), row.names = FALSE)

# Obecny zapis - vsechno si nastavite sami:
write.table(dobre, file.path("vystup", "kavarny.txt"),
            sep = "\t", dec = ",", row.names = FALSE,
            quote = FALSE, na = "", fileEncoding = "windows-1250")

# POZOR na row.names = FALSE. Bez toho vam R do souboru prida sloupec
# s cisly radku, ze ktereho se pri dalsim nacteni stane zahadny sloupec X.
# Zkuste to a podivejte se:
write.csv2(head(dobre, 3), file.path("vystup", "s_cisly_radku.csv"))
readLines(file.path("vystup", "s_cisly_radku.csv"), n = 2)

# Excel:
write_xlsx(dobre, path = file.path("vystup", "kavarny.xlsx"))

# Vic listu najednou - staci pojmenovany list tabulek:
write_xlsx(list(kavarny = dobre, prehled = as.data.frame(table(dobre$mesto))),
           path = file.path("vystup", "kavarny_2listy.xlsx"))

list.files("vystup")


# 7a. Vlastni formaty R: .rds a .RData

# CSV je univerzalni, ale hloupe: nepamatuje si typy. Kdyz data ukladate
# PRO SEBE, pouzijte formaty R.

# --- .rds : JEDEN objekt, pri nacteni mu date jmeno, ktere chcete
saveRDS(dobre, file.path("vystup", "kavarny.rds"))
nactene <- readRDS(file.path("vystup", "kavarny.rds"))
str(nactene)

# --- .RData : VIC objektu najednou, ukladaji se i s puvodnimi JMENY
save(dobre, xl, file = file.path("vystup", "data.RData"))
# rm(dobre, xl)                              # smazani z pameti
load(file.path("vystup", "data.RData"))      # objekty se vrati pod svymi jmeny

# --- save.image() ulozi CELY workspace (vsechno, co mate v pameti)
# save.image(file.path("vystup", "cely_workspace.RData"))

# ROZDIL, ktery si zapamatujte:
#   saveRDS + readRDS  -> jeden objekt, jmeno si volite pri nacteni. PREHLEDNE.
#   save + load        -> vic objektu, jmena se vnucuji. Muze vam TISE
#                         prepsat objekty, ktere uz v pameti mate.
#
# Doporuceni: pouzivejte .rds. Format .RData jen kdyz potrebujete ulozit
# vic veci najednou - a nikdy ne pro data, ktera nekomu posilate.

# A jeste jedno nastaveni RStudia, udelejte ho hned:
#   Tools -> Global Options -> General -> Save workspace to .RData: Never
# Duvod: kdyz se workspace obnovuje, skript se tvari, ze funguje,
# i kdyz nefunguje. Presne to vas potopi v domacich ukolech.

# >>> UKOL 9: Vyexportujte do slozky vystup jen kavarny s hodnocenim
#     nad 4,2 - do CSV, ktere pujde otevrit v ceskem Excelu, bez cisel
#     radku. Pak si soubor otevrete a zkontrolujte diakritiku.


# >>> UKOL 10: Ulozte tutez tabulku jako .rds i jako .csv a porovnejte
#     velikosti souboru pomoci file.size(). Ktery je mensi a proc?


# >>> UKOL 11: Ulozte do jednoho sesitu Excelu dva listy: prvni s celou
#     tabulkou, druhy jen s kavarnami v Praze.


# 8. Co si odnest -------------------------------------------------------------

# - CSV NENI tabulka. Je to text s oddelovaci. Podivejte se do nej
#   readLines(cesta, n = 3) DRIV, nez ho zkusite nacist.
# - Projekt (.Rproj) + relativni cesty. Zadne setwd() s absolutni cestou.
#   file.path() sklada cesty prenositelne mezi systemy.
#   file.exists() je prvni diagnostika, kdyz to nejde nacist.
# - install.packages() jednou, library() v kazde relaci.
#   Balicek se hleda pres CRAN Task Views, ne z hlavy.
# - read.csv()  = carka + tecka.     read.csv2() = strednik + carka.
#   read.table() = vsechno rucne (sep, dec, header, na.strings).
# - Kdyz je v datech rozsypany caj, je to kodovani. fileEncoding.
#   UTF-8 dnes, windows-1250 z ceskeho Excelu. BOM resi "UTF-8-BOM".
# - Excel si pamatuje typy, CSV ne. Datum z CSV je TEXT.
# - Pri exportu row.names = FALSE. Vzdycky.
# - saveRDS/readRDS pro sebe, CSV nebo XLSX pro ostatni.
#
