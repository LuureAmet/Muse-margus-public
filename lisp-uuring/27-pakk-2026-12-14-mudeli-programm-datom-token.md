# Pakk 27 — Mudeli programm meie piiridega, datom-pood, tokenimõõtmine sõltumatult

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 26 kolm küsimust: päris mudeli kirjutatud programm meie piiridega esimesel katsel; datom-poe katse; code-mode sõltumatu tokenimõõtmine. Kuum leid: sõltumatu mõõtmine on olemas ja see ütleb ka, millal code-mode kaotab — alla umbes 16 tööriista. Arvud failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Mudeli programm esimesel katsel: mõlemad keeled töötasid (vaiksemalt)

- **Fact (mõõdetud):** Kaks mudelit said nägemata ülesande ilma tööriistadeta ja ühe katsega: üks kirjutas piiratud S-avaldise, teine Python code-mode programmi, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Fact (mõõdetud):** S-avaldis oli 110 märki, tasakaalus, sügavus 4, kasutas 8 kõnet piirist 10 ja andis tulemuse 370, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Fact (mõõdetud):** Python programm oli 157 märki ja 7 rida ning andis sama tulemuse 370, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Fact (mõõdetud):** Oodatud tulemus meie andmetel on 477 Fact miinus 135 Theory pluss 28 faili ehk 370 ja mõlemad programmid tabasid seda esimesel katsel, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Logic-deduction:** Paki 26 tõestamata küsimus saab nüüd jaatava vastuse selle ülesande ulatuses: mudel kirjutab meie piiridesse mahtuva programmi esimesel katsel, mõlemas keeles. S-avaldis oli lühem ja ühe reaga kontrollitav enne käivitust, Python oli loetavam inimesele.
- **Logic-deduction:** Aus piir, sama mis pakkides 21, 23 ja 24: ülesanne oli lühike, mudelid on samast perest, andmed ei ole programmid tootmistööriistade vastu. See ei lükka ümber paki 17 mõõtmist, kus 6 Common Lisp lahtrit 12-st ei laadinud. Kaks tulemust koos ütlevad: väike piiratud keel töötab, suur päris keel võib kukkuda.

## 2. Datom-pood: parandus ilma ajalugu kustutamata (vaiksemalt)

- **Fact (mõõdetud):** Kõik 876 sildiga väidet pakkidest said datom-kuju: 1754 datomit, iga väide kaks fakti, silt ja pakk, igaüks oma tehingunumbriga, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Fact (mõõdetud):** Ühe Theory väite ümberklassifitseerimine Likely sildile tehti tagasivõtmise ja uue kinnitusena, vana seis as-of enne parandust jäi kättesaadavaks ja uus seis näitas Theory 134 ning Likely 31, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Fact (mõõdetud):** Ühe väite ajalugu on kolm datomit: algne kinnitus, tagasivõtmine ja uus kinnitus, midagi ei kustutatud, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Logic-deduction:** See on paki 3 Datomic idee meie andmetel tõestatud kujul: parandus ei kirjuta vana pakki üle, vaid lisab uue fakti. See sobib Marguse reegliga lisada, mitte kustutada, ja kattekihi ideega pakist 16, aga masinloetavalt.
- **Theory (julgemalt):** Datom-pood pluss checkpoint pakist 22 annab kaks erinevat kaitset: datom ütleb, mis millal muutus, checkpoint ütleb, et midagi ei muudetud salaja. Kumbki üksi ei tee mõlemat.

## 3. Kuum: sõltumatu tokenimõõtmine ütleb, millal code-mode kaotab (vaiksemalt)

- **Fact:** Sõltumatu benchmark 12 ülesande ja 5 mudeliga leidis, et ühe sammuga ülesandel tasub code-mode ära alles umbes 16 tööriistast alates, allpool on tavaline tööriistakõne odavam ja usaldusväärsem. Allikas: https://towardsdatascience.com/code-mode-vs-tool-calling-benchmarks-find-a-16-tool-crossover/
- **Fact:** Sama benchmarki 30 toote ülesandel kasutas tavaline kõne 112424 tokenit ja code-mode 6673 tokenit sama õige vastusega. Allikas: https://towardsdatascience.com/code-mode-vs-tool-calling-benchmarks-find-a-16-tool-crossover/
- **Fact:** Teine sõltumatu mõõtmine 10 ülesande ja 46 tööriistaga sai code-mode tokenisäästuks 62 kuni 91 protsenti, aga väikseimal mudelil tõusis hind ikkagi 11 protsenti. Allikas: https://pypi.org/project/codemode-mcp/
- **Fact:** Sama mõõtmine tunnistab, et code-mode fikseeritud kulu on umbes 450 tokenit ja ühe või kahe väikese tööriistaga kasutab see rohkem tokeneid, mitte vähem. Allikas: https://pypi.org/project/codemode-mcp/
- **Fact:** Eelregistreeritud hindamine 12 serveri ja kuni 1958 segava tööriistaga sai code-mode edu 0,992 vastu 0,857 tavalisel MCP-l ja tokenid 4362 vastu 26602 ülesande kohta. Allikas: https://thelatestinai.com/papers/2611.19123
- **Logic-deduction:** Paki 26 dokumenteeritud vaikus sõltumatu mõõtmise kohta on nüüd täidetud ja vastus on nüansiga: müüjate 98 protsenti on suurte APIde lugu, sõltumatud numbrid on 62 kuni 91 protsenti ja alla läve code-mode kaotab. Vastuolu müüjanumbritega ei silu, see ongi leid.
- **Logic-deduction:** Tagastusvormi vihjed stubides tõstsid edu kuni 39,5 punkti nõrgematel agentidel, rohkem kui ruuter. See on meie vormi ja kontrollija idee pakist 9 teises keeles: kuju kirjeldus on esmajärguline muutuja.

## 4. Meie enda tokeniarvutus samale ülesandele (vaiksemalt)

- **Fact (mõõdetud):** Sama ülesande tööriistakõnede JSON koos vahetulemustega on 194 märki, S-avaldis 110 märki ja Python 157 märki, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Fact (mõõdetud):** 27 paki fan-out tööriistakõnedena on 2096 märki JSON-i, üks programm sama loogikaga on 51 märki, tulemus failis hidden_files/lisp-uuring/mudel-datom-token-pakk27/tulemus.txt
- **Logic-deduction:** Meie arvutus kinnitab sõltumatu benchmarki kuju: kolme kõne juures on sääst väike ja fikseeritud kulu sööb selle ära, fan-out juures on sääst 40-kordne märkides. Meie 3 tööriista on alla 16 läve, seega code-mode meie praeguses mahus ei tasu tokenite pärast, ainult kontrollitavuse pärast.
- **Logic-deduction:** Aus piir: märgid jagatud neljaga on tokenite lähend, mitte päris tokenizer. Suund ja suurusjärk on usaldusväärsed, täpne protsent ei ole.

## 5. Vastuväited (vaiksemalt)

- **Logic-deduction:** Mõlemad mudeliprogrammid olid ühe ülesande ja ühe katse tulemus. Üks edu ei ole määr; paki 17 mõõtmine näitas, et määr võib olla 50 protsenti suuremas keeles.
- **Logic-deduction:** Datom-katse on meie enda kood meie enda andmetel. See tõestab kuju, mitte Datomicu tootmiskäitumist ega jõudlust suures mahus.
- **Logic-deduction:** Sõltumatud benchmarkid on üksikarendajate ja ühe eelregistreeritud paberi töö, mitte standard. Nende numbrid on paremad kui müüjate omad, aga ikka nõrgad allikad absoluutses mõttes.

## 6. Marguse nurk (julgemalt)

- **Theory (julgemalt):** X Labi agentide ruumis on praegu vähe tööriistu, seega code-mode tokenivõit ei ole põhjus. Põhjus on kontroll: programm andmetena, piirid arvudena, lubatud nimekiri. Kui tööriistu tuleb üle 16, tuleb tokenivõit ise juurde.
- **Theory (julgemalt):** Datom-kuju annab Marguse lisada-mitte-kustutada reeglile masinvormi: iga parandus on uus datom, vana jääb, as-of küsimus vastab, mis oli seis siis. See on kattekiht pakist 16 ilma käsitsi märkusteta.
- **Logic-deduction:** Marguse otsused ootavad ikka ja need ei muutu sellest pakist: värav BLOCK või hoiatus, kattekihi heakskiit, R1 kuni R5, päris võti punases tsoonis. See pakk ei loo ühtegi neist.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 27 kaart mudeliprogrammide, datom-poe ja sõltumatu tokenimõõtmisega.
- Järgmine järjekorrast: välisvektorite baiditabel esmaallikast, mitme mudeli sulgude mõõtmine, semantiline kahe väite kontroll, või sisu juurde tagasi pakist 24; Marguse otsused ootavad ikka.
- Tõestamata jäi: mudeliprogrammi edu määr paljudel ülesannetel, datom-poe käitumine suures mahus, tokeniarv päris tokenizeriga.
