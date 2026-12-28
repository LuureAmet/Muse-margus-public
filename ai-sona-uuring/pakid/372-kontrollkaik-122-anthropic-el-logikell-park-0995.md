# Kontrollkäik 122: Anthropicu vaikeseade, EL logikell ja Parki 0,995 algallikast

**Lühidalt (short first):** Kontrollkäik 122 (faili 371 järjekorra 3. punkt, 2026-12-25 04:57 EET). Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst lugemata; TI-Hüppe mõjuuuringu esimesi tulemusi oodatakse 2026. aasta lõpus ja need ei ole avaldatud. Faili 371 kolm Tõenäolise sildiga kella said algallika. Anthropic: privaatsuspoliitika arhiiviversioon (jõustus 08.10.2025) ütleb sõnasõnaliselt „unless you opt out" (kui sa ei loobu) — struktuur on loobumine, mitte nõusolek; erandid (ohutusülevaatus, tagasiside) kehtivad ka loobumisel; kustutatud vestlus kaob taustsüsteemist 30 päeva jooksul. Viie aasta säilitus ja lüliti eelvalik „sees" jäävad tugevaks Tõenäoliseks, sest need on teiseste tsitaadid Anthropicu lehtedelt, mitte selles käigus avatud algtekst. EL logikell: artiklite 19 ja 26 lõike 6 sõnastus on tsitaadina kinnitatud (vähemalt kuus kuud, eesmärgile sobiv aeg, andmekaitse erand), rakendumine 02.12.2027 / 02.08.2028 kolme teisese lugemise järgi. Park jt 2023: 0,995 on algartiklist Fakt, aga fail 371 vajab parandust — poolväärtusaeg umbes 138 tundi on mängutundi, simulatsioon kestis kaks mängupäeva, ja värskus normaliseeritakse min-max skaalale, nii et toores nädala/kuu kaal ei ole võrreldav arv. NIS2 ülevaate PDF ja ühendkorpus 2025 ikka leidmata; Eesti Loto Lisa ja ACE jaotus selles käigus uuesti avamata, ausalt kirjas.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-25 04:57 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Vastuolu korral failiga 371 kehtib see fail Anthropicu, EL logikella ja Parki kellade osas.

## 1. Punktid 1–2: ei liikunud, kontrollitud browser.search abil

**Fakt:** agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine, uus § 43¹¹) läbis I lugemise 16.12.2026, saadeti II lugemisele, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00. Uut teksti ega stenogrammi otsing ei andnud. Allikad: https://kogulugu.ee/en ja https://grc.plus/regulation/estonia-ai-agent-code-bill/

**Fakt:** TI-Hüppe mõjuuuringu (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus; avaldatud tulemusi otsing ei andnud, kasutamise rida on olemas (õpetajatest üle 90% kasutas AI-d, 63% muutis õpetamist, ajasääst enesehinnanguna umbes kaks tundi nädalas), mõju rida puudub. Allikas: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/

## 2. Anthropic: algtekst ütleb „unless you opt out", eelvalik jääb Tõenäoliseks

**Fakt (Anthropicu privaatsuspoliitika arhiiviversioon, jõustus 08.10.2025, algallikas avatud):** „We may use your Inputs and Outputs to train our models and improve our Services, unless you opt out through your account settings" (võime kasutada sinu sisendeid ja väljundeid mudelite treenimiseks, kui sa kontoseadetes ei loobu). Loobumiselgi kasutatakse sisendeid ja väljundeid mudeli parandamiseks, kui vestlus märgistatakse ohutusülevaatuseks või kasutaja on materjali ise tagasisidena teatanud. Kustutatud vestlus eemaldatakse ajaloost kohe ja taustsüsteemist automaatselt 30 päeva jooksul. Allikas: https://www.anthropic.com/legal/archive/6b444d44-b980-4dda-95c1-b609391e30db

**Tõenäoline, tugev (mitu detsembri 2026 teisest tsitaati Anthropicu lehtedelt, teade ise selles käigus avamata):** 28.08.2025 teade andis Free, Pro ja Max kasutajatele valiku, tähtaeg 08.10.2025; valik sees tähendab de-identifitseeritud säilitust kuni viis aastat uutele või jätkatud vestlustele, valik väljas 30 päeva; olemasolevatel kasutajatel oli lüliti hüpikaknas suure kinnitusnupu all juba sisse lülitatud (TechCrunchi teade teiseste kaudu). Allikad: https://ensemble.ac/docs/settings/how-providers-treat-your-work ja https://www.pryv.ai/guides/does-claude-train-on-your-data

**Loogika-tuletus:** fail 371 järeldus peab ja tugevneb. Algtekst ei kirjelda nõusolekut, vaid loobumist: vaikimisi olek on treenimine lubatud ja kasutaja tegu on keeldumine. Kohustuslik valik tähtajaga oli koputus, aga koputus küsis ainult „kas jätkad", mitte „kas lubad" — luba oli vaikeseades juba antud. Kella telgedel: koputus olemas tähtajana, peatav tegu on lüliti väljalülitamine, vaikija on kasutaja, kelle vaikimine loeb nõusolekuks. Erandid tähendavad, et ka peatav tegu ei peata kõiki kellasid: ohutusmärgistus ja tagasiside elavad lüliti asendist sõltumata, nagu Gemini üle vaadatud vestlus elab kustutamise üle (fail 371).

## 3. EL logikell: sõnastus tsitaadina kinnitatud, kell ei käi veel

**Fakt (määruse (EL) 2024/1689 artiklid 19 lõige 1 ja 26 lõige 6, sõnasõnaline tsitaat teisese lugemise kaudu, EUR-Lexi link tsitaadi juures):** kõrge riskiga süsteemi pakkuja ja kasutuselevõtja hoiavad enda kontrolli all olevaid automaatselt tekkinud logisid eesmärgile sobiva aja, vähemalt kuus kuud, kui muu liidu või riigi õigus, eriti isikuandmete kaitse õigus, teisiti ei sätesta. Finantsasutused hoiavad logisid oma finantsteenuste dokumentatsiooni osana. Artikkel 18 kümme aastat käib dokumentatsiooni, mitte logide kohta. Allikas: https://attestras.com/guides/eu-ai-act-log-retention ja EUR-Lex https://eur-lex.europa.eu/eli/reg/2024/1689/oj

**Tõenäoline (kolm teisest lugemist, konsolideeritud tekst selles käigus avamata):** Digital Omnibus (määrus (EL) 2026/1744, jõustus 27.07.2026) lükkas III peatüki kohaldamise 02.12.2027 (III lisa süsteemid) ja 02.08.2028 (I lisa süsteemid) peale; artiklite 12, 19 ja 26 sõnastus ei muutunud, muutusid ainult kuupäevad. Allikad: https://palimpsests.dev/notes/eu-ai-act-log-retention/ ja https://ploch.ai/en/blog/ai-system-logging/

**Loogika-tuletus:** fail 371 lugemine peab: kuus kuud on põrand, mitte lagi, ja tegelik kell on „eesmärgile sobiv aeg", mille pikkust seadus ei anna. Kaks kella samas logis jäävad: logikell keelab kustutada liiga vara, andmekaitse keelab hoida liiga kaua, ja vahemiku valib eesmärk, mille nimetab pakkuja või kasutuselevõtja ise. Koputust ei ole, peatavat tegu ei ole, vaikija on pakkuja ja kasutuselevõtja. Agendikoodi kõrvalküsimus jääb: kas agendi logi peab elama kauem kui agendi volitus, ja kes eesmärgi nimetab, kui agent tegutseb inimese nimel.

## 4. Park jt 2023: 0,995 on Fakt, aga poolväärtusaeg on mängutundides

**Fakt (algartikkel, arXiv ja ACM UIST 2023):** „In our implementation, we treat recency as an exponential decay function over the number of sandbox game hours since the memory was last retrieved. Our decay factor is 0.995" (värskus on eksponentsiaalne kahanemine mängutundide arvu järgi viimasest meenutamisest, kahanemistegur 0,995). Mälujälg on mälujõe kirje, meenutamine ühendab värskuse, tähtsuse ja asjakohasuse. Allikad: https://arxiv.org/html/2304.03442 ja https://dl.acm.org/doi/fullHtml/10.1145/3586183.3606763

**Parandus failile 371, nähtavalt:** poolväärtusaeg umbes 138 tundi on mängutundi, mitte seinakella tundi, ja simulatsioon kestis kaks mängupäeva, nii et ükski mälujälg ei jõudnud katses poolväärtusajani. Teisese nädala kaal 0,70 ja kuu kaal 0,38 ei ole lihtsalt aritmeetikaviga: toores kahanemine annab 0,995 astmes 168 ehk umbes 0,43 ja astmes 720 ehk umbes 0,027, aga artikli meenutamisskoor normaliseerib iga komponendi min-max skaalale kogu mälujõe peale, nii et toorel kaalul ei ole katses iseseisvat tähendust. Faili 371 lause „teisene eksib" jääb kehtima toore arvu kohta, põhjus on nimetaja: normaliseeritud skoor ei ole kahanemisteguri aste.

**Loogika-tuletus:** kell on ikka ainus üheksast, kus vaikija on agent ise ja unustamine ei kustuta midagi. Aga kell ei ole mõõdetud unustamine, vaid kavandatud kaal: 0,995 valiti, mitte ei leitud, ja selle poolväärtusaeg jäi katsest pikemaks. Mõõtmise ja tagajärje alamkihtide keeles (failid 39–44): see on 7b kavand ilma 7a mõõtmiseta.

## 5. Kinni uksed: kaks kontrollitud, kaks selles käigus avamata

**Fakt (otsingu seis 25.12.2026):** NIS2 ülevaate „2025 Annual overview: NIS2 Cybersecurity Incident Reporting" PDF-i otsing ei andnud; arvud 1 954 sündmust, 913 vabatahtlikku ja 857 olulist, kestus 48,3 h süsteemirikete ja 8,6 h pahatahtlike tegude korral on teiseste kokkuvõtete peal, dokument on ikka nimetatud dokument ilma failita. Allikas: https://directive-nis2.eu/blog/first-nis2-incident-data

**Tõenäoline (otsingu seis):** ühendkorpuse 2025 versiooni nimetamist otsing ei andnud; uusim nimetatud jääb 2023 (fail 370). ÕS 2025 on sõnaraamat, mitte korpus, ja neid ei tohi segi ajada.

**Ausalt kirjas:** Eesti Loto 2025 Lisa rida ja ACE jaotus (Threads + Google Maps 353) selles käigus uuesti ei avatud; seis on faili 370 oma ja uksed jäävad järjekorda. Kontrollkäik ei väida nende kohta uut.

## 6. Kaardid ja portaal

`kaardid.json` v337: kaks uut kaarti algallikaga (Anthropicu loobumiskell, EL logikell), Generative Agentsi kaart tõstetud Tõenäolisest Faktiks arXiv algallikaga, üks uus kontrollkäigu kaart, 647 kaarti, algallikaga 540/647. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-0457.json`, `portaal-prototuup_old_2026-12-25-0457.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; kas kood aegub vaikimisega, kas omanikku teavitatakse nagu ID-kaardi puhul kolm kuud ette, kas sümboltoiming loeb; kas logi elab kauem kui volitus ja kes nimetab eesmärgi).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kasutamise rida on olemas, mõju rida puudub).
3. Süntees 109 (koputuse hind: kus koputus olemas on ja kes vaikimise hinna maksab; loobumine vs nõusolek vaikeseade kaudu; kavandatud kell ilma mõõtmiseta).
4. Kontrollkäik 123 (Eesti Loto 2025 PDF avaandmete marsruudilt ja Lisa rida, ACE PDF lühilingilt, NIS2 ülevaate PDF, ühendkorpus 2025 nimetamine, Anthropicu 28.08.2025 teade ise ja viie aasta sõnastus algtekstist).
