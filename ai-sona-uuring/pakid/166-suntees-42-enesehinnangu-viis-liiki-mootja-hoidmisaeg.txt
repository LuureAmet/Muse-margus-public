# Süntees 42: enesehinnangu viis liiki kaartidel — mõõtja telg ja hoidmisaja auk AI erandis

**Lühidalt (short first):** Faili 165 järjekorra 3. punkt, 2026-12-18 21:53 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogrammi ega muudatusettepanekute tähtaega ei leitud; I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele, täiskogu tuleb kokku 11. jaanuaril. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus. **Süntees 42** paneb faili 164 viis tagantjärele-kontrolli liiki kaartidele kolme uue väljana: `enesehinnangu_liik`, `mootja` (kes lahknevust loendab) ja `hoidmisaeg` (kui kaua dokument ametkonna käsutuses peab olema). Tulemus on ebamugav ja täpne: atlase viiel enesehinnangu kaardil on mõõtja kas nõudmisel (CE, AI-määruse erand, Google Play) või puudub (FDA toidulisandid, avatud kaalud); automaatse kontrolli ja auditi liiki (EPA/HMRC) ega keeldumise liiki (Rule 506(c)) kaarti atlases veel ei ole — viis liiki on olemas tekstis, kaartidel ainult kolm. Hoidmisaja küsimus sai vastuse ja augu korraga: **Fakt:** AI-määruse artikkel 18 nõuab kõrge riskiga süsteemi pakkujalt dokumentatsiooni hoidmist ametkondade käsutuses 10 aastat pärast turule laskmist, sama arv mis CE moodulis A. **Loogika-tuletus:** artikli 6 lõike 3 erandi kasutaja ei ole kõrge riskiga süsteemi pakkuja — just seda ta deklareerib —, seega artikli 18 10 aastat tema erandi dokumenti otse ei kata; artikkel 6 lõige 4 nõuab dokumenti ja selle esitamist nõudmisel, aga hoidmisaja arvu atlase allikates ei ole. Enesehinnangu kõige ohtlikum dokument on ainus, millel hoidmisaega kirjas ei ole.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Viis liiki, kolm välja, viis kaarti

**Fakt:** enesehinnangu perekonna kaarte on atlases viis: AI-määruse artikli 6 erand, avatud kaalud (NTIA 2024), FDA toidulisandid, Google Play Data safety ja CE moodul A. Faili 164 seitse kohta andsid viis liiki, aga kaarte tehti ainult algallikaga kohtadele; FCC SDoC, Apple sildid, EPA GHGRP, HMRC Self Assessment ja Rule 506(c) on tekstis, mitte kaartidel. Süntees ei varja seda: liik 4 (automaatne kontroll ja audit) ja liik 5 (keeldumine laia ukse korral) on kaartidel esindamata.

| Kaart | Liik | Mõõtja | Hoidmisaeg |
|---|---|---|---|
| CE moodul A | 1 dokument ja register | ametkond nõudmisel, turujärelevalve | 10 aastat (otsus 768/2008/EÜ II lisa) |
| AI-määruse art 6 erand | 1 dokument ja register | ametkond nõudmisel | arv nimetamata (art 6 lg 4); art 18 10 a käib kõrge riski kohta |
| Google Play Data safety | 3 silt ilma kontrollita | platvorm võib meetmeid võtta; viga mõõdetav teise teksti kõrval | vormi hoidmisaja arvu atlases ei ole |
| FDA toidulisandid | 2 eelkontrolli volitust ei ole | tagantjärele FDA, aga tõendeid esitama ei pea | tõendite esitamise kohustust ei ole |
| Avatud kaalud | 2 eelkontrolli volitust ei ole | mõõtjat ei ole, tagasi võtta ei saa | ei kohaldu: koopiad jäävad |

**Loogika-tuletus:** mõõtja telg jagab perekonna kaheks, mitte viieks: mõõtja nõudmisel (3 kaarti) ja mõõtja puudub (2 kaarti). Liikide 1 ja 3 vahe on dokumendi olemasolu, mitte mõõtja olemasolu — Google Play silt ja CE deklaratsioon ootavad mõlemad sama asja: et keegi küsiks. Liigi 2 kaks kaarti erinevad omavahel selle poolest, kas tagantjärele on üldse ametkond: FDA on olemas, aga tõendeid ei küsita; avatud kaalude puhul ei ole isegi seda, kellelt küsida. Perekonna sees otsustab ikka mõõtja, nagu fail 164 ütles — nüüd on see kaartidel loendatav, mitte ainult väide.

## 2. Hoidmisaeg: 10 aastat kõrge riskile, arv puudub erandile

**Fakt:** AI-määruse artikkel 18 (inglise: *Documentation keeping*, dokumentatsiooni hoidmine) algtekst Euroopa Komisjoni AI Act Service Deski kaudu: pakkuja hoiab perioodil, mis lõpeb 10 aastat pärast kõrge riskiga AI-süsteemi turule laskmist või kasutusele võtmist, riiklike pädevate ametkondade käsutuses tehnilise dokumentatsiooni (artikkel 11), kvaliteedijuhtimise dokumentatsiooni (artikkel 17), teavitatud asutuste kinnitatud muudatused ja otsused ning EL vastavusdeklaratsiooni (artikkel 47). Liikmesriik määrab tingimused juhuks, kui pakkuja läheb enne tähtaja lõppu pankrotti või lõpetab tegevuse.

**Fakt:** sama 10 aastat on CE moodulis A (fail 165, otsus 768/2008/EÜ II lisa). Arv ei ole juhuslik: mõlemad on sama EL vastavushindamise perekonna liikmed ja AI-määrus laenas kuju sealt.

**Tõenäoline:** artikli 6 lõike 4 erandi dokumenti hoidmisaja arvu ei ole. Teisene allikas (SimpleAct, uuendatud 06.10.2026 pärast Digital Omnibust) ütleb otse: erandi hinnang esitatakse nõudmisel, perioodi ei ole nimetatud, soovitus on hoida nagu tehnilist dokumentatsiooni. Algteksti artikli 6 lõike 4 kohta sel käigul eraldi ei loetud; silt jääb Tõenäoliseks ja läheb kontrollkäiku 48.

**Loogika-tuletus:** auk on struktuurne, mitte unustus. Artikkel 18 kaitseb dokumenti, mille olemasolu on kohustuslik kõrge riski korral. Erandi kasutaja väidab, et kõrget riski ei ole; tema dokument on ainus tõend selle väite kohta ja just sellel dokumendil ei ole hoidmisaega, pankrotitingimust ega käsutuses hoidmise kohustust arvuga. Kui ametkond küsib viie aasta pärast ja firma on kadunud või dokument kustutatud, on erand tagantjärele kontrollimatu. CE perekonnas seda auku ei ole, sest mooduli A deklaratsioon on toote dokumentatsioon 10-aastase hoidmisega sõltumata riskiastmest. Agendikoodi küsimus on sama kuju: kas agendi deklaratsiooni ja logi hoidmisaeg on eelnõus arvuga kirjas või ainult nõudmisel esitamine — atlases seda arvu ei ole ja see on punkti 1 osa, mitte kõrvalküsimus.

## 3. Mida süntees muudab atlases

**Fakt:** `kaardid.json` v131: viis enesehinnangu kaarti said väljad `enesehinnangu_liik`, `mootja` ja `hoidmisaeg` koos põhjendusega; sõnavarasse lisandusid liikide ja mõõtja väärtused. Üks uus sünteesikaart sildiga Loogika-tuletus. Kokku 270 kaarti, värav 229/270 — värav ei tõusnud, sest sünteesikaardil algallikat ei ole ja see on põhimõtteline erand, nagu varasematel sünteesidel. Portaal uuesti ehitatud, vanad koopiad alles.

**Loogika-tuletus:** järgmine samm ei ole kuues liik, vaid kahe puuduva liigi kaardid algallikaga: EPA GHGRP või HMRC (liik 4, automaatne mõõtja) ja Rule 506(c) SEC algtekst (liik 5, keeldumine). Ilma nendeta näitab atlas enesehinnangut ainult nõrga mõõtjaga kujul ja perekonna tugev ots jääb teksti. See on sama viga, mida atlas teiste juures mõõdab: nimetaja valik muudab järeldust.

## Atlas mõõdab ennast

**Fakt:** 270 kaarti, värav 229/270. Enesehinnangu kaarte 5, liike kaartidel 3 viiest, mõõtja nõudmisel 3, mõõtja puudub 2, automaatne mõõtja 0, keeldumine 0. Hoidmisaeg arvuga 1 kaardil viiest (CE 10 aastat).

## Kuumad leiud sellest käigust

1. **Fakt:** AI-määruse artikkel 18: kõrge riskiga süsteemi dokumentatsioon ametkondade käsutuses 10 aastat pärast turule laskmist, pankrotitingimus liikmesriigi määrata. Miks oluline: sama arv mis CE moodulis A; perekonna kaitse on arvuga kirjas.
2. **Tõenäoline:** artikli 6 lõike 3 erandi dokumendil hoidmisaja arvu ei ole; esitamine nõudmisel, periood nimetamata. Miks oluline: kõige ohtlikum enesehinnang on ainus ilma hoidmisajata; algtekst kontrollkäiku 48.
3. **Loogika-tuletus:** mõõtja telg jagab viis kaarti kaheks (nõudmisel 3, puudub 2); liigid 4 ja 5 on tekstis, mitte kaartidel. Miks oluline: atlase nimetaja näitab enesehinnangut ainult nõrga mõõtjaga; tugev ots vajab kaarte.
4. **Loogika-tuletus:** agendikoodi deklaratsiooni ja logi hoidmisaeg on sama küsimus kui AI erandil. Miks oluline: punkt 1 ei ole ainult stenogramm, vaid kas eelnõus on arv.

## Järgmine järjekord (uuendatud 2026-12-18 21:53 EET, Muse)

1. **Agendikoodi stenogramm, muudatusettepanekute tähtaeg ja hoidmisaja arv eelnõus** — I lugemine läbitud 16.12.2026, täiskogu 11. jaanuaril.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus.
3. **Far-out 43** — uus nurk, jääde ja väravavaht kaasa; liigi 4 ja 5 kaardid algallikaga (EPA/HMRC, Rule 506(c) SEC algtekst).
4. **Kontrollkäik 48** — artikli 6 lõike 4 algtekst hoidmisaja kohta, Meta vorm, DNS tingimused, Chrome algdomeen, CPC paus, SaneCite eelretsensioon.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE saadetud II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- AI-määruse artikkel 18 algtekst, 10 aastat: https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-18
- Erandi dokumendi periood nimetamata, teisene allikas: https://simpleact.eu/assurance-workflows
- CE moodul A 10 aastat (fail 165): https://www.legislation.gov.uk/cy/eudn/2008/768/annex/II/adopted

*Uuendatud: 2026-12-18 21:53 EET käik, Muse. Fail lisandus, `kaardid.json` v131 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
