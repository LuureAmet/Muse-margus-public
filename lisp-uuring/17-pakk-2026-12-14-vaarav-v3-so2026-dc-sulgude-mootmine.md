# Pakk 17 — värav v3 ehitatud, SO 2026 protsendid esmaallikast, DC praegune kasutus, sulgude mõõtmine kirjanduses, kadunud artefakt leitud

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 16 soovitus (värav cron-runi lõppu run-artefaktiviite reegliga) koos paki 13 (SO 2026 kasutusprotsendid, DC praegune kasutus) ja paki 10 (mudelite sulgude täpsus) küsimustega ning paki 16 lahtise artefaktiotsinguga. Kood ja tulemus: hidden_files/lisp-uuring/vaarav-pakk17/ (gate3.py, tulemus.txt, tulemus.json). Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud.

## 1. Värav v3: run-väide kannab artefaktiviidet, artefakt kontrollitakse olemasolu järgi (vaiksemalt)

- **Fact (mõõdetud):** Värav v3 rakendab paki 16 reeglit koodina: Fact rida peab kandma samal real URL-i, artefaktiviidet, pack-ref-i või dokumenteeritud vaikuse märget, ja run-sõna (mõõdetud, käivitatud, audit, simuleer, eraldatud, katse) ilma artefaktiviite või URL-ita annab hoiatuse. Tulemus: hidden_files/lisp-uuring/vaarav-pakk17/tulemus.txt
- **Fact (mõõdetud):** Uus kontroll, mida v2 ei teinud: artefaktiviite tee kontrollitakse failisüsteemis olemasolu järgi, nii et väljamõeldud artefaktiviide ei pääse läbi. Tulemus: hidden_files/lisp-uuring/vaarav-pakk17/tulemus.json
- **Fact (mõõdetud):** Kuus vastase testi käitusid kõik õigesti: toetamata väide BLOCK, naaberrea lekke katse BLOCK, run-sõna ilma artefaktita BLOCK koos hoiatusega, olematu artefakt BLOCK, päris artefakt PASS, mitmuse pack-ref pakkidest PASS. Tulemus: hidden_files/lisp-uuring/vaarav-pakk17/tulemus.txt
- **Fact (mõõdetud):** Kõik 17 pakki värav v3 all: PASS pakid 03, 04, 05, 07, 13, 14, 15, 16; BLOCK vanemad pakid 01, 02, 02b, 06, 08, 09, 10, 11, 12, kokku 54 toetamata Fact rida ja 36 run-sõna hoiatust. Tulemus: hidden_files/lisp-uuring/vaarav-pakk17/tulemus.json
- **Logic-deduction:** BLOCK vanadel pakkidel ei ole uus halb uudis, vaid sama T0 pilt teisest mõõdikust: pakid 08, 10, 11, 12 on mõõtmispakid, kus run-väited kandsid artefaktiviidet paki päises, mitte igal real. Värav v3 on edaspidi kirjutamisreegel uutele pakkidele, mitte tagasiulatuv karistus; vanade ridade katmine on kattekihi töö pakist 16.
- **Logic-deduction:** Artefakti olemasolukontroll muudab värava olemust: v2 kontrollis vormi (kas viide on real), v3 kontrollib ka viite tõesust (kas fail on olemas). See on sama samm nagu LOOM trust gate pakis 11: lubadusest saab värav ainult siis, kui kontroll ulatub maailmani, mitte ainult tekstini.
- **Theory (julgemalt):** Järgmine samm on värav cron-runi enda lõppu nii, et pakk, mis väravast läbi ei saa, ei jõua lehele enne parandust. See on nüüd tehniliselt valmis; puudu on ainult Marguse otsus, kas BLOCK tähendab peatust või ainult hoiatust raportis.

## 2. Kadunud artefakt leitud: pakk 01 rida 37 ei ole enam T0 (vaiksemalt)

- **Fact:** Paki 01 rea 37 väite artefakt on olemas väljaspool LISP-uuringu kausta: Hy provenance süsteem tag/why/untag elab failis workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/provenance.hy koos testifaili ja käivituslogiga samas kaustas.
- **Fact:** Käivituslogi run-2026-12-11-1342.log samas d2-lisp kaustas näitab 18 testi, kõik PASS, sealhulgas Fact pluss Guess annab Guess ja nõrgim võidab mõlemat pidi. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/run-2026-12-11-1342.log
- **Fact:** Sama kaust näitab, et töö ei peatunud 11. detsembril: derive.hy (12. dets), sealed.hy ja aliasjob.hy (13. dets), ed25519.hy, signed.hy ja checker.hy (13. dets õhtu) on provenance peale ehitatud kihid. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/README.md
- **Logic-deduction:** Paki 16 ainus katmata T0 auk on nüüd kaetud: 11 august 11 on dispositsiooniga, ja viimane ei olnud vale väide ega kadunud töö, vaid artefakt teises kaustas ilma viiteta. Õppetund on täpne: viide peab olema rea peal, sest kaustade vaheline otsing maksab ühe terve paki jagu tööd.
- **Theory (julgemalt):** d2-lisp kihid (provenance, derive, sealed, signed, checker) on sisuliselt sama usaldusmasin, mida pakid 11, 12, 14, 16 ja 17 on teist teed ehitanud: silt levib, nõrgim võidab, allkiri ja kontrollija. Kaks paralleelset ehitust samale ideele on tõend, et idee on koormav, mitte juhuslik.

## 3. SO 2026 kasutusprotsendid esmaallikast (vaiksemalt)

- **Fact:** Stack Overflow 2026 arendajauuringu esmaallikas annab keelte andmelehel Lisp desired 3,5 protsenti ja admired 55,4 protsenti ning Clojure desired 2,5 ja admired 48,7 protsenti. Allikas: https://survey.stackoverflow.co/2026/technology/data/da-language
- **Fact:** Sama uuringu aegrida näitab 2026. aasta kasutust: Lisp 2,6 protsenti ja Clojure 1,3 protsenti vastajatest, JavaScript 62,0 ja Python 58,0 protsenti. Allikas: https://survey.stackoverflow.co/2026/technology/data/languages-timeseries
- **Fact:** Keelte küsimusele vastas 14 099 inimest ja valida võis mitu keelt, nii et protsendid on osakaal vastajatest, mitte turuosa. Allikas: https://chandoo.org/forum/threads/most-used-programming-languages.65720/
- **Logic-deduction:** Pilt on nüüd täielik ja kooskõlas paki 06 scorecardiga: kasutajaid on vähe (2,6 ja 1,3 protsenti), aga neist, kes kasutavad, imetleb keelt üle poole (55,4 ja 48,7 protsenti). Lisp ei ole surev keel, vaid väike ja rahulolev keel; probleem on värbamine ja ökosüsteem, mitte kasutajate rahulolu.
- **Logic-deduction:** Admired protsent on paki 06 Lisp Curse majandusloo teine pool: keel, mida kasutajad armastavad, ei tekita survet ühele standardile koonduda. Rahulolu ja killustatus on sama nähtuse kaks külge.

## 4. Naughty Dog DC praegune kasutus: vaikus esmaallikas, nõrk allikas ütleb elus (vaiksemalt)

- **Fact:** GOALi Wikipedia leht ütleb, et Naughty Dog läks GOALilt ära Sony surve ja tehnoloogia jagamise tõttu ning tegi seejärel Scheme-põhise DC keele, mida kasutati PlayStation 3 mängudes Uncharted ja The Last of Us. Allikas: https://en.wikipedia.org/wiki/Game_Oriented_Assembly_Lisp
- **Fact:** OpenGOAL kogukonnaprojekt on aprilliks 2026 teinud Jak triloogia pordid Windowsile, macOS-ile ja Linuxile, mis on 100 protsenti läbimängitavad, GOAL kompilaator C++ keeles. Allikas: https://en.wikipedia.org/wiki/Game_Oriented_Assembly_Lisp
- **Likely:** Nõrk allikas (fännileht, mitte stuudio) väidab, et DC on ikka kasutusel ja The Last of Us Part II Remastered sisaldab ligi 8000 DC faili, neist üle 5000 state scripti. Allikas: https://www.noobfeed.com/articles/naughty-dog-custom-languages-games
- **Fact (dokumenteeritud vaikus):** Esmaallikat DC praeguse kasutuse kohta ei leidunud ka sellel otsingul: stuudio enda viimane kinnitus on RacketCon 2013 ajast pakist 13, ja uuemad väited on teise käe. Allikas: https://news.ycombinator.com/item?id=29987501
- **Logic-deduction:** DC lugu kinnitab paki 05 mustrit: idee võidab, sulud jäävad maha. GOAL suri organisatsiooni, mitte tehnika tõttu; DC elas edasi just seepärast, et ta oli väike kiht C++ peal, mitte terve maailm. Väike keel suure süsteemi sees elab kauem kui terve Lisp maailm.

## 5. Sulgude täpsus kirjanduses: mõõtmine on olemas ja see ei ole Lispile meelitav (julgemalt ja vaiksemalt)

- **Fact:** Novembri 2026 mõõtmine (Zenodo, timetable-ab) testis LLM koodikirjutajaid 7 keeles, 81 jooksu ja 36 invariandiga ning leidis, et 6 Common Lisp lahtrit 12-st ei laadinud üldse (tasakaalustamata sulud, reader vead, muutuja funktsioonina kutsutud), JavaScriptil laadis 12 lahtrit 12-st. Allikas: https://zenodo.org/records/23858118
- **Fact:** Sama mõõtmine lükkas ümber väite, et S-expressionid on kõige kompaktsemad (Common Lisp 7506 märki vs JavaScript 5933 viie operatsiooni juures) ja keele eelis muutus intervalliks 1,008 korda, mille usaldusvahemik ületab 1,0. Allikas: https://zenodo.org/records/23858118
- **Fact:** Sama mõõtmine kinnitas kolm asja Lisp kasuks: expansion-aja tagasilükkamine, null tseremoonia kulu ja live-image REPL säästab märke (9028 asemel 5957). Allikas: https://zenodo.org/records/23833023
- **Fact:** NeurIPS 2025 paber näitab mehhanismi: keelemudelid eksivad tasakaalustatud sulgude genereerimisel, sest vigased komponendid varjutavad terved, ja steering meetod RASteer tõstis mõne mudeli täpsuse 0 protsendilt ligi 100 protsendini. Allikas: https://neurips.cc/virtual/2025/loc/san-diego/poster/120187
- **Logic-deduction:** See on vastuolu paki 01 teooriaga, et sulud on masinale kingitus, ja vastuolu tuleb näidata, mitte siluda: sulud on kingitus kontrollijale (puu on nähtav), aga koormus kirjutajale, ka siis, kui kirjutaja on LLM. ASL ja Lacuna väited pakist 04 eeldavad, et mudel kirjutab sulge hästi; mõõtmine ütleb, et pool lahtritest ei laadinud.
- **Logic-deduction:** Järeldus ei ole sulgudest loobumine, vaid kontrollija kohustuslikkus: kui 6 lahtrit 12-st kukub laadimisel, peab iga S-expressioni kirjutav agent töötama koos readeri ja väravaga, mis kukkumise kohe tagasi annab. Meie värav v3 on täpselt see kiht, ainult väidete, mitte koodi jaoks.
- **Theory (julgemalt):** Kui sulgude viga on mehhanismi, mitte oskuse viga, siis parandab seda tööriist, mitte treening: reader, mis parandab või lükkab tagasi kohe, muudab 50 protsenti laadimiskukkumisi ühe parandusringiga õnnestumisteks. Agentkeele võitja ei ole see, kellel on ilusaim süntaks, vaid see, kellel on kiireim tagasilükkamine.

## 6. lisp-over-linux ja Lean Machine süvitsi (vaiksemalt)

- **Fact:** everton/lisp-over-linux on MIT litsentsiga, loodud 10. detsembril 2026, 7 tähte: SBCL on PID 1 ja kogu userland palja Linuxi kerneli peal, ilma shelli, systemd ja X serverita, framebufferile joonistab Lisp ise. Allikas: https://github.com/everton/lisp-over-linux
- **Fact:** Sama repo ütleb, et keskkonnas elab LLM agent, mille tööriistad on image enda introspektsioon, ja boot ahel on firmware, kernel EFI rakendusena, väike C preinit, SBCL. Allikas: https://github.com/everton/lisp-over-linux
- **Fact:** Lean Machine on Schevana idee Lean keeles: kogu töölaud on üks väärtus, mis kunagi kohapeal ei muutu, nii et üks undo võtab kõik tagasi, ka REPL-is tehtud definitsioonid ja uuesti laetud rakendused. Allikas: https://vuink.com/post/tvguho-d-dpbz/dharmatech/lean-machine
- **Logic-deduction:** Kaks projekti näitavad Lisp masina idee kahte vastandlikku tulevikku: lisp-over-linux hoiab elusa image-i (muuda kõike töötamise ajal) ja Lean Machine hoiab muutmata väärtust (üks undo kõigile). Marguse reegel ära kirjuta vanu pakke üle on Lean Machine pool; agentide ruumi elus töö on lisp-over-linux pool. Mõlemad on vaja, eri kihtides.
- **Theory (julgemalt):** lisp-over-linux on lähim asi Marguse agent-OS visioonile pakist 07, mis on päriselt olemas ja MIT litsentsiga: agent elab image-is, tööriistad on introspektsioon. Kui X Lab kunagi oma masinat proovib, on see õppematerjal, mitte nullist ehitamine.

## 7. Marguse nurk

- **Logic-deduction:** Marguse lauale tuleb sellest pakist kolm otsust. Esimene: kas värav v3 BLOCK peatab paki lehele jõudmise või ainult hoiatab raportis. Teine: kas kattekiht pakist 16 kiidetakse heaks, nüüd kui ka viimane auk on kaetud. Kolmas: kas d2-lisp kihid ja LISP-uuringu värav ühendatakse üheks usaldusmasinaks või jäävad kaks paralleelset ehitust.
- **Theory (julgemalt):** Sulgude mõõtmine annab Marguse enda reeglile uue põhjenduse: silt iga väite juures ja värav enne avaldamist ei ole bürokraatia, vaid reader vigade vastu. Inimene eksib sulgudega, mudel eksib sulgudega, kontrollija ei eksi. See on tarkus, arukus, mõistmine koodina: ära usalda kirjutajat, usalda kontrolli.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 17 kaart värav v3, leitud artefakti, SO 2026, DC ja sulgude mõõtmise leidudega.
- Järgmine järjekorrast: värav cron-runi lõppu Marguse otsuse järgi; d2-lisp kihtide süvitsi lugemine ja ühendamine väravaga; mudelite sulgude täpsus oma mõõtmisega fikseeritud ülesannetel; Schevana litsents ja Modus kasutajate arv ikka vaikus.
- Tõestamata jäi: DC praegune kasutus esmaallikast, kas sulgude laadimiskukkumine kordub teiste mudelitega, Marguse otsused värava, kattekihi ja reeglite R1 kuni R5 kohta.
