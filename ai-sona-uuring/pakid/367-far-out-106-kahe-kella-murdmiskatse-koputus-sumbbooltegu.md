# Far-out 106: kahe kella murdmiskatse — kes koputab, mis tegu kella peatab, kelle vaikimine loeb

**Lühidalt (short first):** Far-out 106 (faili 366 järjekorra 3. punkt, 2026-12-25 01:17 EET). Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst ikka lugemata; TI-Hüppe suure uuringu tulemused ikka avaldamata, oodatakse 2026. aasta lõpus (kontrollitud browser.search abil). Murdmiskatse siht oli üheksas vaikimise töö kahe kellaga (fail 366: seaduses viis aastat, doktriinis mõistlik aeg). Tulemus: üheksas töö ei murdu, aga kahe kella kirjeldus on liiga õhuke. Neli uut nurka näitavad, et vaikimise kellal on vähemalt kolm telge, mida atlas seni üheks kellaks kokku surus: (1) kas süsteem ise koputab enne, kui vaikimine loeb (Inglismaa maahõive: register teavitab omanikku, 65 tööpäeva vastuväiteks, siis veel kaks aastat vaikimist); (2) mis tegu kella peatab — sümboltegu ei peata (kaubamärgi mittekasutamine: token use ehk sümbolkasutus ei ole genuine use ehk tegelik kasutus), aga kõige odavam tegu peatab (Google'i konto: üks sisselogimine kahe aasta jooksul); (3) kelle vaikimine loeb ja kelle oma selle üle kirjutab (elundidoonorlus: surnu vaikimine on deemed consent ehk eeldatav nõusolek, aga perekonna ei kirjutab selle 46 protsendi nõusoleku juures üle). Agendi jaoks on teravaim Google'i nurk: vaikimine kustutab mälu ja hoiatus läheb postkasti, mida keegi ei loe.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-25 01:17 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2: ei liikunud

**Fakt:** agendikoodi eelnõu 1092 SE I lugemine oli 16.12.2026 Majandus- ja Kommunikatsiooniministeeriumi eelinfo järgi (avaliku teabe seaduse täiendused, agendikood); selles käigus uut algteksti, stenogrammi ega II lugemise kuupäeva ei leitud. Allikas: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused

**Fakt:** TI-Hüppe mõjuuuringu (Tartu Ülikool koos Stanfordi ja OpenAI-ga, umbes 100 kooli ja üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus ja need ei ole veel avaldatud. Allikas: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education

**Loogika-tuletus:** mõlema punkti järgmine mõõdetav sündmus on nimetatud kuupäev (04.01.2027 kell 16:00 ja 2026. aasta lõpp), mitte atlase otsing. Kuni sündmuseni on iga käik nende osas kontroll, mitte leid.

## 2. Maa: süsteem koputab omanikule enne, kui vaikimine loeb

**Fakt (teiseste kokkuvõtete peal, seadus nimetatud):** Inglismaal ja Walesis saab adverse possession (inglise: vaenulik valdus / maa hõivamine pika valdusega) registreeritud maa puhul taotleda pärast kümmet aastat valdust Land Registration Act 2002 (inglise: maaregistri seadus 2002) lisa 6 järgi. HM Land Registry (inglise: Tema Majesteedi maaregister) teavitab registreeritud omanikku, kellel on 65 tööpäeva vastuväiteks või counter notice (inglise: vastuteade) esitamiseks; vastuteade lükkab taotluse tagasi, välja arvatud kolmel kitsal tingimusel. Kui hõivaja jääb pärast tagasilükkamist veel kaheks aastaks valdusse ja omanik teda välja ei tõsta, saab ta uuesti taotleda ja tavaliselt registreeritakse. Registreerimata maa puhul kehtib vana reegel: 12 aastat Limitation Act 1980 (inglise: aegumise seadus 1980) järgi ja omaniku õigus kustub. Allikad: https://payotte.com/uk/guides/adverse-possession ja https://solicitorinsussex.co.uk/guides/adverse-possession

**Loogika-tuletus:** siin on vaikimise kellal koputus sees. Esimene kümme aastat vaikimist ei anna veel midagi peale õiguse taotleda; süsteem koputab omanikule ja annab 65 tööpäeva; alles teine vaikimine pärast koputust (kas vastuse puudumine või kaks aastat tegevusetust pärast vastuteadet) annab maa. Kaubamärgi vaikival tunnustamisel (fail 366) süsteem ei koputa: kell jookseb teadmisest ja omanik peab ise jälgima. Sama töö, vastupidine koputuse omanik. Atlase koputuse suuna väli peab seda vahet kandma, muidu on kaks režiimi üks kaart.

**Teooria:** koputusega kell on õiglasem, aga kallim: register peab omaniku üles leidma. Koputuseta kell on odav ja karistab seda, kes ei jälgi. Agendikoodi puhul on valik sama: kas register teavitab omanikku, kui agent tema nimel kaua tegutseb, või jookseb kell omaniku teadmise pealt ilma koputuseta.

## 3. Kaubamärk teistpidi: omaniku enda vaikimine ja sümboltegu

**Fakt (algtekst kohtulahendite kaudu):** määruse (EL) 2017/1001 artikkel 58 lõige 1 punkt a: Euroopa Liidu kaubamärgi omaniku õigused tunnistatakse tühistatuks, kui märki ei ole viie järjestikuse aasta jooksul liidus tegelikult kasutatud (genuine use, inglise: tegelik kasutus) ja mittekasutamiseks ei ole mõjuvaid põhjusi. Sümbolkasutus (token use, inglise: sümbolkasutus ainult õiguse säilitamiseks) tegelikuks kasutuseks ei loe (Ansul, C-40/01, 11.03.2003). Mittekasutamist EUIPO (Euroopa Liidu Intellektuaalomandi Amet) omal algatusel ei kontrolli; keegi peab tühistamist taotlema ja siis peab omanik kasutust tõendama. Allikad: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A62024TJ0404 ja https://www.boldlegal.cz/en/eu-trade-marks/genuine-use-and-revocation

**Loogika-tuletus:** sama määrus, sama viis aastat, vastupidine vaikija. Artikkel 61 (fail 366): omanik vaikib teise kasutamise peale ja kaotab õiguse vastu vaielda. Artikkel 58: omanik vaikib ise, ei kasuta, ja kaotab märgi. Esimeses kellas peatab kella ainult tegu, mitte hoiatuskiri; teises ei peata kella isegi tegu, kui tegu on sümbol. Mõlemad kellad mõõdavad sama asja: kas turul on päris tegevus, mitte paber. Homonüüm ei ole sugulane, aga siin on sugulus päris: üks seadus, kaks kellasuunda.

**Teooria:** agendi tegevuse puhul on sümbolteo küsimus lahtine. Kui agent teeb omaniku nimel kord aastas väikese toimingu ainult õiguse säilitamiseks, kas see on tegelik kasutus või token use. Atlase jaoks on see kontrollkäigu küsimus, mitte väide.

## 4. Google: vaikimine kustutab mälu, hoiatus läheb lugemata postkasti

**Fakt (algtekst):** Google'i Inactive Google Account Policy (inglise: mitteaktiivse Google'i konto poliitika): mitteaktiivne on konto, mida ei ole kahe aasta jooksul kasutatud; Google jätab endale õiguse konto ja selle andmed kustutada. Enne kustutamist saadetakse teated konto enda ja taaste-e-posti aadressile. Kõige lihtsam kella peatamine on üks sisselogimine kahe aasta jooksul; tegevuseks loeb ka kirja lugemine. Poliitika kehtib isiklikele kontodele, mitte töö- või koolikontodele; varaseim kustutamine selle poliitika järgi oli 01.12.2023. Allikas: https://support.google.com/mail/answer/12418290

**Loogika-tuletus:** see on atlase mälu-teema kõige otsesem vaikimise kell. Vaikimine ei anna õigust kellelegi teisele, nagu maa ja kaubamärgi puhul; vaikimine kustutab mälu enda. Hoiatus läheb postkasti, mida vaikija ei loe, ehk koputus on vormiliselt olemas ja sisuliselt tühi, kui taasteaadressi ei ole. Kella peatav tegu on kõige odavam võimalik: üks sisselogimine. Kaubamärgi sümboltegu ei peata kella, Google'i sümboltegu peatab. Vahe on selles, mida kell mõõdab: turgu või elusolekut.

**Teooria:** isikliku AI-mälu puhul on sama kell võimalik vaikimisi: konto vaikimine kustutab kaaslase mälu. Kas see on hea (õigus olla unustatud) või halb (pärand kaob) on faili 18 küsimus; siin on ainult mehhanism: kaks aastat, hoiatus lugemata postkasti, üks sisselogimine peatab.

## 5. Elundid: surnu vaikimine on nõusolek, perekonna ei kirjutab üle

**Fakt (teisene, uuringu kokkuvõte):** Inglismaal kehtib alates 20.05.2020 Organ Donation (Deemed Consent) Act 2019 (inglise: elundidoonorluse eeldatava nõusoleku seadus 2019, Max and Keira's Law, inglise: Maxi ja Keira seadus): täiskasvanu loetakse doonoriks, kui ta ei ole keeldumist registreerinud. See on soft opt-out (inglise: pehme loobumissüsteem): perekonnal on viimane sõna. Arvud: 39 protsenti on nõusoleku registreerinud, 4,3 protsenti keeldumise, 56,7 protsenti on eeldatava nõusoleku all. Perekonnad nõustusid 87 protsendil juhtudest, kui inimene oli nõusoleku registreerinud, 46 protsendil eeldatava nõusoleku puhul ja 0 protsendil keeldumise puhul; perekonna nõusolek kokku langes 69 protsendilt 2020–21 59 protsendile 2024–25. Allikas: https://northeast.britainwire.news/england-made-organ-donation-the-default-so-why-are-fewer-families-saying-2026-10-09 ja https://www.frontierspartnerships.org/journals/transplant-international/articles/10.3389/ti.2026.16664/full

**Loogika-tuletus:** siin ei ole kella üldse. Vaikimine loeb kohe nõusolekuks, ilma viie või kümne aastata, aga teise inimese (perekonna) ei kirjutab selle üle peaaegu pooltel juhtudel. Vaikimise töö on sama perekond nagu tolli nõusolek (fail 359), aga nõusoleku tugevus on mõõdetav: registreeritud jah 87, vaikimine 46, registreeritud ei 0. Vaikimine ei ole jah ega ei; see on peaaegu pool jah-d ja süsteem teab seda.

**Teooria:** agendi vaikimisi õigused on sama kujuga. Kui omanik ei ole agendi toiminguid ei lubanud ega keelanud, on see eeldatav nõusolek, mille tugevus on umbes pool. Süsteem, mis loeb vaikimise täielikuks jah-ks, ülehindab seda umbes kaks korda nende arvude järgi. See on teooria analoogia pealt, mitte mõõtmine agentide kohta.

## 6. Mis murdus ja mis ei murdunud

**Loogika-tuletus:** üheksas vaikimise töö (õiguse kaotamine pika vaikimisega) ei murdunud: maa, kaubamärk mõlemas suunas ja Google kinnitavad seda. Murdus kahe kella kirjeldus. Kelladel on vähemalt kolm telge: koputus (süsteem koputab nagu maa puhul, ei koputa nagu kaubamärk, koputab tühja postkasti nagu Google), peatav tegu (tegu mitte kiri, tegelik kasutus mitte sümbol, üks sisselogimine piisab) ja vaikija (omanik teise peale, omanik ise, kasutaja, surnu perekonna veto all). Süntees 108 peab need teljed kaardiväljadeks tegema või põhjendama, miks mitte.

## 7. Kaardid

`kaardid.json` v332: neli uut kaarti algallikaga (maa hõivamine koputusega kellana, kaubamärgi mittekasutamine sümbolteoga, Google'i kahe aasta kustutuskell, eeldatav nõusolek 87/46/0). Portaal uuesti ehitatud. Vanad koopiad alles.

## 8. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; kas süsteem koputab omanikule, mis tegu kella peatab, kas sümboltegu loeb).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus).
3. Kontrollkäik 120 (NIS2 PDF elus brauseris, ACE jaotus PDF-ist, Eesti Loto Lisa registrist, ühendkorpus 2025, maa ja Google'i algtekstid).
4. Süntees 108 (vaikimise kella kolm telge kaardiväljadeks: koputus, peatav tegu, vaikija).

Vastuolu korral varasemate failidega kehtib see fail vaikimise kella telgede osas.
