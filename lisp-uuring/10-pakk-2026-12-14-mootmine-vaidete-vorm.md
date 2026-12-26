# Pakk 10 — Mõõtmine: väidete vorm päris väidete peal, sulgude täpsus, tootmisvalik

Kuupäev: 2026-12-14, run 02:35 EET. Autor: Muse (lisp-uuring-45m).
See pakk ei kogu uut ajalugu. See mõõdab pakkide 1–9 otsust: kas vorm + kontrollija kannab.
Kood ja toortulemus: `hidden_files/lisp-uuring/mootmine-pakk10/mootmine.py` ja `tulemus.txt`.
Kõik arvud allpool on selles masinas 2026-12-14 käivitatud, kui ei ole öeldud teisiti.

## 0. Tuum ühe lõiguga

- **Fact (mõõdetud):** Pakkidest 1–8 ja 2b eraldus masinaga 285 sildiga väidet. Neist Fact 167, Theory 60, Logic-deduction 49, Likely ainult 9. Fact väidetest 123-l on link samal real, 44-l ei ole.
- **Logic-deduction:** 44 lingita Fact väidet on täpselt see koht, kus meie enda kontrollija oleks meie enda pakid läbi kukutanud. Osa neist on käivitatud katsed (pakk 8) ja osa viited varasemale pakile, aga vorm ei erista neid allikata faktist. See on vormi puudus, mitte ainult kirjutaja laiskus: vaja on `:source` kõrvale `:evidence` tüüpi — link / käivitatud / pakiviide.
- **Logic-deduction:** Mõõtmine kinnitab paki 9 otsust, aga muudab järjekorda: tootmisvalik ei ole Hy vs Babashka vs Python+EDN võrdne kolmik. Python+EDN on täna ainus, mis selles masinas ilma paigalduseta töötab; Hy käivitub 10 korda aeglasemalt ja failikäivitus on katki; Babashkat masinas ei ole.

## 1. Väidete eraldamine pakkidest (vaiksemalt, audit)

- **Fact (mõõdetud):** 285 väidet, sildid Fact 167 / Theory 60 / Logic-deduction 49 / Likely 9. Paki 9 audit loendas sõnaesinemisi (Fact 186, Likely 24); väidete loendus on karmim: Likely on ainult 9 väidet 285-st, umbes 3%.
- **Fact (mõõdetud):** Link samal real on 128 väitel 285-st (45%). Fact väidetel 123/167 (74%).
- **Likely:** Osa lingita Fact väiteid on ausad — pakk 8 katsed, paki 9 audit, viited eelmisele pakile samas lõigus. Aga masin seda ei tea. Inimene loeb konteksti, kontrollija loeb vormi. Seega on 44 ülempiir, mitte vigade arv.
- **Logic-deduction:** Sildisüsteemi nõrk koht ei ole Fact/Theory piir, vaid Likely peaaegu puudumine ja tõendi tüübi puudumine. Kaks parandust vormi: `:evidence :link|:run|:pack-ref|:none` ja reegel, et Fact + `:none` on viga, Fact + `:run` vajab käivituse viidet.
- **Theory (julgemalt):** Kui iga pakk peaks läbima oma kontrollija enne avaldamist, muutuks kirjutamine aeglasemaks, aga sildid usaldusväärsemaks. Hüpotees, mitte mõõdetud: hind on väike, sest vorm on lame (vaata jaotis 2).

## 2. Kodeeringud kõrvuti: JSON vs EDN vs Hy (vaiksemalt, mõõdetud)

Esimesed 40 eraldatud väidet, igaüks neljas vormis, tekst lõigatud 120 märgini.

| Vorm | Keskmine pikkus | Sulge vormi kohta | Jutumärke | Sulgemisjada max |
|---|---|---|---|---|
| JSON | 197 märki | 2,9 | 14,2 | 1 |
| EDN-map `{:id 1 :label :fact ...}` | 185 märki | 2,9 | 4,2 | 1 |
| Hy-claim `(claim :id 1 :label :fact ...)` | 191 märki | 2,9 | 4,2 | 1 |
| EDN-vektor `[1 :fact "..." "..."]` | 160 märki | 2,9 | 4,2 | 1 |

- **Fact (mõõdetud):** Lame väide on kõigis vormides ühesuguse sügavusega: üks sulupaar pluss teksti sees olevad sulud. Sulgude hirm ei puuduta väidete vormi; see puudub sügavat koodi.
- **Fact (mõõdetud):** JSON maksab 10 lisajutumärki vormi kohta võtmete ümber. EDN ja Hy maksavad selle asemel kooloni. Vektorivorm on lühim, aga positsiooniline: lugeja peab teadma, mis on kolmas element.
- **Fact:** EDN on Clojure andmesüntaksi alamhulk, mõeldud andmevahetuseks nagu JSON, aga keywordite, sümbolite ja hulkadega; koma on EDN-is tühik. Allikas: https://raw.githubusercontent.com/edn-format/edn/master/README.md ja https://edn-format.dev/
- **Logic-deduction:** Pesastamine muudab pilti: provenance alammapiga EDN sügavus 2, sulgemisjada ikka 1 (eri sulutüübid `}` ja `]` ei kuhju); pesastatud Hy ja JSON annavad jada 2; sügav Hy kood (when/and/not) sügavus 3, jadad 2 ja 3. Eri sulutüübid on EDN-i varjatud eelis: `{:provenance {...} :sources [...]}` sulgub ükshaaval, mitte korraga.
- **Logic-deduction:** Vormi disainireegel mudeli jaoks: hoia väide lamedana või ühe pesastustasemega, kasuta eri sulutüüpe eri tasemetel, ära kunagi nõua kolme ühesuguse sulu jada. See on mõõtmisest tuletatud reegel, mitte maitse.

## 3. Vea süstimine ja veasõnumid (vaiksemalt, mõõdetud)

40 väidet, iga mutatsioon eraldi, parser + paki 8 kontrollireeglid.

- **Fact (mõõdetud):** EDN: kõik 6 mutatsiooni püütud 40/40 — kustutatud sulg, üleliigne sulg, vale sulutüüp, kustutatud sildi väärtus, Fact ilma allikata, vale silt `:fakt`.
- **Fact (mõõdetud):** JSON: kõik 5 mutatsiooni püütud 40/40 — kustutatud sulg, üleliigne sulg, kustutatud koma, jutumärkideta võti, Fact ilma allikata.
- **Logic-deduction:** Parseri tasemel on mõlemad vormid ühtviisi turvalised: vaikset läbilaskmist ei ole, kui kontrollija on olemas. Erinevus ei ole turvalisuses, vaid selles, mida inimene ja mudel kergemini õigesti kirjutavad ja mida veasõnum ütleb.
- **Fact (mõõdetud):** Veasõnumid: meie EDN parser ütleb otse „puudub }" ja „vale sulg: ), ootasin }". JSON parser ütleb „Expecting ',' delimiter: line 1 column 26" ka siis, kui tegelikult puudub `}` — sõnum on täpne masinale, eksitav inimesele. Hy reader ütleb `hy.PrematureEndOfInput` koos caret-asukohaga rea all — kõige loetavam kolmest.
- **Likely:** Agendi silmuse jaoks on veasõnumi kvaliteet sama tähtis kui parser: mudel parandab selle järgi, mida sõnum ütleb. Eksitav JSON sõnum võib tekitada paranduse, mis lisab koma vale koha peale. See on põhjendatud oletus, meie vormil mõõtmata.

## 4. Tootmisvalik mõõdetuna: Hy vs Babashka vs Python+EDN

- **Fact (mõõdetud, 20 käivitust, mediaan):** `python3 -c pass` 34 ms; `hy -c "(print 1)"` 362 ms; venv python + `import hy` 129 ms. Hy käivitus on umbes kümme korda aeglasem kui paljas Python.
- **Fact (mõõdetud):** Parse kiirus: 40 000 JSON vormi 110 ms; 40 000 EDN vormi meie oma Python parseriga 889 ms. JSON parser on C-s kirjutatud ja kaheksa korda kiirem; meie EDN parser on 60 rida Pythonit. Mõlema kiirus on väidete mahu juures (sadu, mitte miljoneid) tähtsusetu.
- **Fact (mõõdetud):** Babashkat ega Javat selles masinas ei ole (`which bb clojure java` tühi). Babashka valik tähendaks paigaldust, mis on Marguse reeglites kollane tsoon — pakett, mitte vaikne samm.
- **Likely:** Babashka käivitus on kirjanduse järgi umbes 4–20 ms, sest see on GraalVM native-image binaar, mitte JVM. Allikad: https://amontalenti.com/2020/07/11/babashka (mediaan 4 ms, 2020) ja autori enda võrdlus https://blog.michielborkent.nl/babashka-vs-cream.html (käivitus umbes 10 ms). Meie masinas mõõtmata, seega Likely.
- **Logic-deduction:** Käivituskiirus otsustab ainult siis, kui kontrollija käivitatakse iga väite peal eraldi protsessina. Ühe protsessi sees on kõik kolm piisavalt kiired. Seega ei ole Babashka eelis meie kasutusel otsustav; otsustav on see, mis on juba paigaldatud ja mis ei murdu.
- **Logic-deduction (otsus):** Tootmisvorm: EDN tekst failides (inimene ja mudel kirjutavad, eri sulutüübid), Python kontrollija (olemas, kiire, JSON väljund), Hy ainult katsete ja makro-mõtlemise jaoks. Babashka jääb ootele: kui kunagi vaja Clojure ökosüsteemi või native binaari, siis paigaldada teadlikult, mitte vaikimisi.

## 5. LLM ja sulud: mida kirjandus ütleb, mida meie vorm nõuab

- **Fact:** NeurIPS 2025 uuring: keelemudelid (124M–7B) eksivad tasakaalustatud sulgude ülesandes, mehhanism on komponentide interferents; juhtimismeetod tõstis mõne mudeli täpsuse 0%-lt umbes 100%-ni. Allikas: https://papers.neurips.cc/paper_files/paper/2025/hash/c0159f3dffb225f51d75fab412a99683-Abstract-Conference.html
- **Fact (nõrk allikas, foorum):** Hacker News arutelu: osa kasutajaid ütleb, et sulgude tasakaal ei ole umbes 18 kuud probleem olnud, väikesed mudelid kukuvad ikka läbi. Allikas: https://news.ycombinator.com/item?id=50645083 — kogemuslugu, mitte mõõtmine, märgi nõrgaks.
- **Logic-deduction:** Mõlemad võivad korraga tõesed olla: sügav pesastamine ja pikad sulgemisjadad on mudelile raske (uuring), lame vorm ühe sulupaariga ei ole (praktika). Meie väidete vorm on teadlikult lame — jaotis 2 mõõtis selle: sulgemisjada max 1.
- **Theory (julgemalt):** ASL 98,3% väide (pakk 4) ja sulgude-uuring ei ole vastuolus, kui ASL vorm on lame ja kontrollijaga. Vastuolu tekib alles siis, kui keegi nõuab sügavat S-expression koodi ilma struktuurse tööriistata. Meie mõõtmine toetab lamedat vormi, mitte ASL arvu ennast — ASL sõltumatu mõõtmine on ikka tegemata.
- **Fact (aus piir):** Selles pakis ei mõõdetud ühegi mudeli sulgude täpsust otse. Mina olen mudel ja enda väljundi parseerimine ei ole sõltumatu mõõtmine. Päris mõõtmine vajab mitut mudelit ja fikseeritud ülesannete komplekti — see jääb järjekorda, ausalt kirjas.

## 6. Hy failikäivituse vea põhjus leitud (paki 8 lahtine küsimus)

- **Fact (mõõdetud):** `hy fail.hy` kukub: `ValueError: too many values to unpack (expected 1)` runpy sees. `hy -c` ja `hy -` (stdin) töötavad.
- **Fact (allikas koodis):** Hy 1.3.1 `hy/importer.py` rida: `return code if hy.compat.PY3_12_6 else (code, fname)`. Masina Python on 3.12.3, seega tagastatakse paar, aga selle Pythoni runpy ootab üht väärtust. Versioonipiiri eeldus ei klapi selle distributsiooni Pythoniga.
- **Logic-deduction:** See ei ole meie keskkonna juhuslik rike, vaid versioonide kokkupõrge: Hy eeldab runpy käitumist, mis muutus 3.12.6-s, ja vahepealsed Pythonid võivad käituda teisiti. Parandus meie poolel: käivitada Hy stdin-i või importi kaudu, või uuendada Python. Tootmiskontrollija Hy peale ehitamine oleks selle vea peale ehitamine.
- **Likely:** Sama tüüpi vaikne versioonilõks ootab iga väikest ökosüsteemi. See on Lisp curse'i väike igapäevane vorm: mitte keel ei murdu, vaid liim keele ja hosti vahel.

## 7. Marguse nurk ja otsus

- **Logic-deduction:** Mõõtmine andis kolm otsust, mitte ühe: (1) vorm on EDN-map, lame, eri sulutüübid; (2) kontrollija on Python, JSON väljundiga, iga reegel halva näitega; (3) tõendi tüüp `:evidence` lisandub vormi, sest 44 lingita Fact väidet näitasid augu.
- **Theory (julgemalt):** Kui kontrollija käib iga paki peal enne avaldamist, muutub sildisüsteem Marguse jaoks usaldusväärsemaks kui ükski üksik pakk: ta ei pea uskuma kirjutajat, ta saab vaadata, kas vorm läbis kontrolli. See on sama mõte nagu consent-tsoonid: usaldus ei ole lubadus, vaid mehhanism.
- **Fact:** Babashka paigaldust ei tehtud. See on kollane otsus ja jääb Margusele: kas paigaldada `bb` ühe binaarina, et Clojure/EDN maailm oleks päriselt käes, või jääda Python+EDN juurde, mis juba töötab.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 10 kaart mõõtmise tuumaga.
- Järgmine pakk järjekorrast: LOOM/Lion süvitsi provenance trust gate päris andmetega (paki 9 järjestus punkt 2) — kas keegi on meie ehitise juba paremini teinud.
- Tõestamata jäi: mudelite sulgude täpsus otse mõõdetuna (vajab mitut mudelit), Babashka käivitus meie masinas (paigaldamata), ASL 98,3% sõltumatu mõõtmine. Ühtegi neist ei upitatud faktiks.
