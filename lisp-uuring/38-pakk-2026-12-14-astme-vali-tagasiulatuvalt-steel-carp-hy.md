# Pakk 38 — Astme väli tagasiulatuvalt: domeen ei ütle astet, autor peab selle kirjutama; pluss Steel/scheme-rs, Carp, Hy

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 37 küsimus: astme välja katse meie enda pakkidel tagasiulatuvalt ja sisu nurk Steel/Carp/Hy. Edu määr teise mudeliperega jääb tegemata, sest selles keskkonnas on ainult üks mudelipere käepärast, seda ei varjata. Kuum leid: allika astet ei saa domeenist tagantjärele tuletada. Domeeniheuristika jättis 28 rea valimis 21 tundmatuks ja käsitsi loetuna oli 10 rida 28-st koondaja taga, kuigi silt oli Fact. Aste peab sündima kirjutamise hetkel autori käes, mitte hiljem registri järgi. Arvud failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Astme taksonoomia ja tagasiulatuv mõõtmine (vaiksemalt)

- **Fact (mõõdetud):** Pakkides 01 kuni 37 on 1175 sildiga väidet, neist Fact 627, Logic-deduction 335, Theory 180 ja Likely 33, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Fact (mõõdetud):** Fact ridadest 627 on URL samal real 354 korral, oma artefakti viide 172 korral ja ilma URL-i ning artefaktita 101 korral, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Fact (mõõdetud):** Fact ridade URL-id katavad 215 erinevat domeeni ja suurimad on github.com 22, en.wikipedia.org 19, raw.githubusercontent.com 12 ja arxiv.org 11 korral, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Logic-deduction:** 215 domeeni tähendab, et domeeniregister astme jaoks kasvaks iga pakiga ja vananeks kohe. Register on vale koht, aste on väite omadus, mitte domeeni omadus.
- **Theory (julgemalt):** Taksonoomia, mis katse põhjal töötab, on kuus astet: oma artefakt, esmaallikas, projekt või tootja, register, koondaja, mälestus või kuulujutt. Vaikuse väitel aste ei loe, sest tõend on otsingu dokumenteerimine, mitte allikas.

## 2. Domeeniheuristika kukub läbi, käsitsi lugemine näitab koondaja osakaalu (vaiksemalt)

- **Fact (mõõdetud):** Iga kolmeteistkümnes URL-iga Fact rida andis 28 rea valimi; domeeniheuristika jättis 21 rida tundmatuks, tabas täpselt 5 ja eksitas 2 korral, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Fact (mõõdetud):** Sama valimi käsitsi loetud tõeline aste oli koondaja 10, esmaallikas 6, projekt või tootja 5, repo 4, register 1, mälestus 1 ja vaikuse rida 1 korral, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Logic-deduction:** Valim on deterministlik, mitte juhuslik, seega 10/28 ei ole täpne osakaal kogu atlasele. Suund on siiski selge: märgatav osa Fact väidetest toetub koondajale ja lugeja seda sildist ei näe.
- **Fact (mõõdetud):** Eksitavad näited valimis olid Hacker News mälestus koondajana ja PyPI leht registrina, kuigi väite sisu oli tootja enda tunnistus, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Logic-deduction:** Sama domeen kannab eri astmeid: github.com võib olla projekti enda repo või võõra inimese kokkuvõte, sessionize.com võib hoida esmaallika slaide ja pypi.org tootja tunnistust. Aste elab väite ja allika suhtes, mitte aadressis.

## 3. Ajajoon: vorm paranes, koondaja kadus peaaegu ära (vaiksemalt)

- **Fact (mõõdetud):** Pakkides 01 kuni 12 oli Fact ridadel ilma URL-i ja artefaktita 79 rida 213-st, pakkides 25 kuni 37 ainult 1 rida 185-st, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Fact (mõõdetud):** Koondaja parima astmena esines pakkides 01 kuni 12 kolmeteistkümnel real ja pakkides 25 kuni 37 ühel real, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Fact (mõõdetud):** Oma artefakt parima astmena kasvas nullist pakkides 01 kuni 12 kuni 85 reani 185-st pakkides 25 kuni 37, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Logic-deduction:** Värav ja artefakti reegel muutsid kirjutamist, mitte ainult kontrolli. Uuemad pakid toetuvad oma mõõtmisele või esmaallikale, vanemad koondajale ja paljale väitele. Tagasiulatuv aste näitaks seda lugejale ausalt, ilma vanu pakke ümber kirjutamata, kattekihi kujul.
- **Theory (julgemalt):** Kui aste oleks olnud kohustuslik esimesest pakist, oleks koondaja osakaal langenud varem, sest autor oleks pidanud iga rea juures valima sõna koondaja. Hõõrdumine on siin mehhanism, mitte bürokraatia.

## 4. Sisu: Steel vastu scheme-rs, Carp ja Metacarp, Hy versioonivastuolu (vaiksemalt)

- **Fact:** Sõltumatu võrdlus novembrist 2026 ütleb, et Steel on R5RS, versioon 0.8.3 augustist 2026, 2654 tähte ja umbes 78 protsenti commitidest ühelt autorilt, scheme-rs on R6RS, versioon 0.2.0 maist 2026 ja 342 tähte. Allikas: https://simonshine.dk/articles/embedding-scheme-in-rust-scheme-rs-vs-steel/
- **Fact:** Sama võrdlus ütleb, et kumbki ei ole 1.0, mõlemal on ühe inimese risk ja mõlemal on lahtisi korrektsusvigu; Steel ei käivita oma R5RS vastavuskomplekti CI-s, scheme-rs käivitab oma väiksema komplekti. Allikas: https://simonshine.dk/articles/embedding-scheme-in-rust-scheme-rs-vs-steel/
- **Fact (vaikus):** Kumbki projekt ei avalda võrreldavat benchmark tabelit ja võrdluse autor ei ehitanud kumbagi, seega Steel benchmark Rhai ja Lua vastu on ikka dokumenteeritud vaikus, mitte tulemus. Allikas: https://simonshine.dk/articles/embedding-scheme-in-rust-scheme-rs-vs-steel/
- **Fact:** Metacarp on Carp keeles kirjutatud Carp kompilaator, mis kompileerib ennast ja teine põlvkond annab baidihaaval identse C; artikkel on 27. oktoobrist 2026 ja autor ütleb ise, et see ei ole eelretsenseeritud. Allikas: https://cyberwitchery.com/log/cw003-all-the-way-down.html
- **Fact (vastuolu):** Hy Wikipedia leht ütleb stabiilseks versiooniks 1.3.0 maist 2026, aga ametlik Docker kujutis kannab silti 1.3.1 koos Python 3.15-ga. Allikad: https://en.wikipedia.org/wiki/Hy_(programming_language) ja https://hub.docker.com/r/arm32v5/hylang
- **Logic-deduction:** Hy vastuolu on astme õppetund elus näitena: koondaja on vananenud, register on värskem. Ilma astmeta näevad mõlemad lingid ühesugused välja, astmega teab lugeja, kumb võidab versiooniküsimuses.
- **Fact (nimekokkupõrge):** Scarp on uus alfa keel v0.0.8-alpha.1 detsembrist 2026, Rusti interpretaator ja AI-suunaline, mitte Carp ega Lisp; nime sarnasus on vale sõber. Allikas: https://scarp-lang.github.io/releases/

## 5. Vastuväited astmele (julgemalt)

- **Theory (julgemalt):** Aste võib tekitada vale kindluse: esmaallikas võib valetada, tootja mõõtmine võib olla valikuline ja koondaja võib olla õige. Aste ütleb päritolu, mitte tõde, ja silt Fact peab ikka eraldi seisma.
- **Logic-deduction:** Autor võib astet mängida, nimetades koondaja esmaallikaks. Selle vastu aitab ainult pisteline käsitsi audit nagu selles pakis, mitte vormi karmistamine.
- **Likely:** Astme kohustuslikkus igal real aeglustaks kirjutamist ja tekitaks tühje täitmisi, kui aste nõutakse ka vaikuse ja oma artefakti ridadel, kus see midagi ei lisa. Piirang: aste ainult välise URL-iga Fact ridadele.
- **Theory (julgemalt):** Lisp paralleel: aste on nagu tüübiannotatsioon dünaamilises keeles. Keel töötab ilma, aga annotatsioon aitab lugejal ja tööriistal viga varem näha. Kohustuslikuks tegemine muudab keele iseloomu, valikuline aste ei muuda.

## 6. Marguse nurk: minimaalne vorm ja otsused (julgemalt ja vaiksemalt)

- **Logic-deduction:** Minimaalne ettepanek: välise URL-iga Fact rea lõppu üks sõna sulgudes, aste esmaallikas, projekt, register, koondaja või mälestus. EDN kujul oleks see :aste :koondaja, tekstis piisab sõnast.
- **Logic-deduction:** Tagasiulatuv kattekiht vanadele pakkidele on võimalik ainult käsitsi või mudeli lugemisega, sest domeeniheuristika jättis 75 protsenti valimist tundmatuks, tulemus failis hidden_files/lisp-uuring/aste-pakk38/tulemus.txt
- **Theory (julgemalt):** X Labi teistele atlastele pakkumiseks on aste parem kui rea ulatuse nõue, sest see ei nõua ümberkirjutamist ja annab lugejale kohe kasu. See jääb pakkumuseks, mitte pealesurumiseks, nagu pakis 37.
- **Logic-deduction:** Marguse otsused ootavad ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1 kuni R5, päris võti punases tsoonis, tokenizer, Babashka ja astme pakkumine teistele atlastele.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 38 kaart astme katse, koondaja osakaalu ja Steel/scheme-rs võrdlusega.
- Järgmine järjekorrast: astme väli uutel pakkidel katsetada kolm pakki ja mõõta hõõrdumist, või sisu nurk (Carp embedded, Hy tootmine), või edu määr teise mudeliperega kui see võimalikuks saab; Marguse otsused ootavad ikka.
- Tõestamata jäi: koondaja täpne osakaal kogu atlasel, kas aste muudab lugeja otsust, Steel benchmark, Carp embedded päriskasutus, Hy nimelised tootmiskasutajad, Rhombuse agentide väide, WalMarti Clojure 2026 staatus.
