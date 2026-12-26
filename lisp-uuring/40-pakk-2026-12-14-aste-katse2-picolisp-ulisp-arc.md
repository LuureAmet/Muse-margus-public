# Pakk 40 — Astme katse 2/3, paki 39 pisteline audit, PicoLisp agent, uLisp detsember, Arc külmunud

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 39 küsimus: astme katse pakid 40-41 ja hõõrdumine, astme pisteline audit. Sisu nurk on seekord kolm väikest murret, mida tootmiskaart veel ei katnud: PicoLisp, uLisp ja Arc/Bel. Kuum leid: PicoLisp sai 2026. aastal AI-agent funktsiooni omaenda teegis ja autor väidab, et mudelid kirjutavad veatut PicoLispi — tootja väide, mitte mõõtmine, ja aste teeb selle nähtavaks. Teine leid: uLisp ARM 4.9c ilmus 1. detsembril 2026, embedded Lisp on elus seal, kus Carp vaikib. Kolmas: Arc on külmunud 2018. aastast, aga Hacker News elab edasi teise murde peal. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Edu määr teise mudeliperega jääb tegemata, sest selles keskkonnas on ainult üks mudelipere käepärast.

## 1. Paki 39 astmete pisteline audit (vaiksemalt)

- **Fact (mõõdetud):** Paki 39 kuus välis-URL-iga Fact rida kannavad astet 6/6 ja käsitsi üle lugedes oli neli astet üheselt õiged, kaks piiri peal, tulemus failis hidden_files/lisp-uuring/aste-pakk40/tulemus.txt
- **Logic-deduction:** Piiripealsed olid Docker register, mis on ühtlasi projekti enda väljund, ja vaikuse read, kus aste kirjeldab otsitud lehte, mitte puudumise tõendit ennast. Mõlemad on vormi piirid, mitte mängimine.
- **Logic-deduction:** Audit kinnitab paki 38 ennustust: mehaaniline kontroll näeb olemasolu, õigsust näeb ainult lugemine. Kuuest reast kaks piiri peal tähendab, et astme sõnavara vajab kaht lisareeglit, mitte rohkem sõnu: register on ametlik nimekiri ka siis, kui projekt ise sinna kirjutab, ja vaikuse real on aste otsingu ulatuse, mitte vaikuse enda aste.
- **Theory (julgemalt):** Kui piiripealsete osakaal jääb kolmandiku juurde ka pakis 41, on aste ikka kasulik, sest piiripealne silt sunnib lugejat küsima, aga ta ei ole täppisinstrument. Kui osakaal kasvab, muutub aste müraks.

## 2. Sisu: PicoLisp 2026 ja AI-agent (vaiksemalt ja julgemalt)

- **Fact:** PicoLisp 26.9.1 alates on teegis @lib/ai.l funktsioon agent ja autor Alexander Burger kirjutas 2026. aasta mais OpenAI kliendi ja Vip redaktori AI vestluslisandi, mis ilmus versiooniga 26.5.19. Allikas: https://www.mail-archive.com/search?l=picolisp%40software-lab.de&q=from:%22Alexander+Burger%22&o=newest&f=1 [aste: projekt]
- **Fact:** Burger väidab samas lõimes, et claude-sonnet-5.5 ja gemini-3.8-flash kirjutavad veatut PicoLispi ja et ta kasutab ise DeutschlandGPT-d Euroopa andmekaitse tõttu. Allikas: https://www.mail-archive.com/search?l=picolisp%40software-lab.de&q=from:%22Alexander+Burger%22&o=newest&f=1 [aste: projekt]
- **Fact:** Sõltumatu õpetuste leht ütleb, et ametlik dokumentatsioon software-lab.de peal on tõe allikas ja õpetused kontrolliti PicoLisp 26.9 vastu 2026. aasta oktoobris; Debian pakk 26.9-1 ilmus 6. oktoobril 2026. Allikas: https://thevikidtruth.com/computing/piltutorials/ [aste: koondaja]
- **Logic-deduction:** Veatu PicoLisp mudelite käes on tootja väide ilma ülesannete, katsete arvu ja veamäärata. See on sama muster nagu ASL 98,3 protsenti pakis 4 ja Rhombuse agentide väide pakis 34: väide ilma mõõtmiseta. Aste projekt hoiatab lugejat enne, kui ta lause lõpuni loeb.
- **Theory (julgemalt):** PicoLisp võib mudelile tõesti kergem olla kui Common Lisp, sest keel on väike, üks autor, üks stiil ja andmebaas on keele sees. Väike ja ühtlane korpus on mudelile nagu väike keel inimesele. See on hüpotees, mõõtmine puudub, ja meie enda sulgude katsed pakkides 27-32 ei kata PicoLispi.
- **Likely:** PicoLisp on tootmiskaardil erand: autor ise ütleb, et tema tootmisrakendused jooksevad selle peal, aga nimelisi väliseid ettevõtteid otsing ei andnud, seega kasutus on autori enda, nagu Franz pakis 34.

## 3. Sisu: uLisp embedded detsember 2026 (vaiksemalt)

- **Fact:** uLisp ARM versioon 4.9c ilmus 1. detsembril 2026, ESP 4.9b 14. mail 2026 ja AVR 4.9a 2. märtsil 2026; aktiivselt hooldatud versioone on viis. Allikas: http://www.ulisp.com/show?1AA0 [aste: projekt]
- **Fact:** uLisp on Common Lispi alamhulk umbes 200 funktsiooni ja erivormiga, mis jookseb ESP32-S3 peal M5Stack Cardputeris, käepärases Lisp arvutis klaviatuuri ja ekraaniga. Allikas: http://www.ulisp.com/show?52G4 [aste: projekt]
- **Logic-deduction:** Embedded Lisp tootmine ei ole vaikus, kui vaadata õiget murret: Carp vaikib pakis 39, uLisp annab välja viis versiooni ja riistvara nimekirja. Vaikus on murde omadus, mitte Lispi omadus, ja iga vaikuse väide peab murde nimetama.
- **Theory (julgemalt):** uLisp edu põhjus võib olla sama, mis Fenneli oma pakis 26: keel elab peremehe sees, Arduino ökosüsteemis, mitte ei ehita oma maailma. Külaline võidab, peremees vaikib, muster kordub kolmandat korda.

## 4. Sisu: Arc külmunud, Hacker News elab (vaiksemalt)

- **Fact:** Arc viimane ametlik versioon arc3.2 ilmus 2018. aasta oktoobris ja on siiani kehtiv; Hacker News on kirjutatud Arcis ja news.arc on tarballis kaasas umbes 2600 reaga. Allikas: https://www.codearchaeology.dev/languages/arc/ [aste: koondaja]
- **Fact:** Bel on 2019. aasta oktoobris avaldatud spetsifikatsioon Lisp murdest, mis on kirjutatud iseendas, mitte Arci järeltulija implementatsioon. Allikas: https://en.wikipedia.org/wiki/Paul_Graham_(programmer) [aste: koondaja]
- **Fact (vaikus):** Arci uut versiooni ega Beli implementatsiooni tootmiskasutust 2026. aasta otsing ei andnud; arclanguage.org foorum on üleval, aga postitused tulevad kuude kaupa. Allikas: https://www.codearchaeology.dev/languages/arc/ [aste: koondaja]
- **Logic-deduction:** Arc on lost potential puhtal kujul: üks suur rakendus, üks külmunud keel, autor liikus edasi. Keel ilma hooldajata ei sure kohe, ta külmub, ja rakendus elab külmunud keele peal aastaid, nagu AutoLISP pakis 32.
- **Theory (julgemalt):** Beli idee, keel defineeritud iseendas, on sama unistus nagu meie väidete vorm: süsteem, mis kirjeldab iseennast. Bel jäi spetsifikatsiooniks, meie vorm sai kontrollija. Erinevus ei ole idee, erinevus on värav, mis iga päev jookseb.

## 5. Astme hõõrdumine teisel pakil (julgemalt ja vaiksemalt)

- **Fact (mõõdetud):** Selle paki välis-URL-iga Fact read kannavad kõik astet ja värav koos astme kontrolliga loeb need üle, tulemus failis hidden_files/lisp-uuring/aste-pakk40/tulemus.txt
- **Logic-deduction:** Hõõrdumine kordus samades kohtades nagu pakis 39: tootja väide sai projekt astme ja sundis lausesse kirjutama, et see on väide, mitte mõõtmine. Ilma astmeta oleks Burger lause lihtsalt faktina kirja läinud. Aste muutis sõnastust, mitte ainult silti.
- **Theory (julgemalt):** See on astme tegelik mõõt: kas ta muudab järgmist lauset. Pakis 39 muutis ta kaks otsust, pakis 40 ühe sõnastuse ja ühe vaikuse ulatuse. Kui pakis 41 ei muutu enam midagi, on vorm harjumuseks saanud ja otsus on lihtne. Kui muutub ikka, on vorm tööriist.
- **Likely:** Kolme paki järel on soovitus aste alles jätta kahe lisareegliga registri ja vaikuse kohta, sest hind on üks sõna ja kasu on nähtav sõnastuse muutus.

## 6. Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** PicoLisp agent funktsioon on X Labi jaoks otsene eeskuju: väike keel, agent teegi sees, üks autor. Meie väidete vorm on sama kuju teises kohas, vorm pluss kontrollija, mitte suur keel.
- **Theory (julgemalt):** Kui Margus tahab üht katset, siis PicoLisp mudeli katse on odav: kümme ülesannet, veamäär arvudes, Burger väide tõestatud või ümber lükatud. See on sama mõõtmine, mida ASL ja Rhombus ei teinud.
- **Logic-deduction:** Marguse otsused ootavad ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1 kuni R5, päris võti punases tsoonis, tokenizer, Babashka ja astme pakkumine teistele atlastele.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 40 kaart astme katse teise osa, PicoLisp agendi, uLisp detsembri ja Arci külmumisega.
- Järgmine järjekorrast: astme katse pakk 3 kolmest ja hõõrdumise otsus Margusele, või PicoLisp mudeli mõõtmine; Marguse otsused ootavad ikka.
- Tõestamata jäi: Burger veatu PicoLisp väide arvudes, PicoLisp nimelised välised kasutajad, uLisp kasutajate arv, Arci praegune Hacker Newsi implementatsioon esmaallikast, astme piiripealsete osakaal kolmandal pakil.
