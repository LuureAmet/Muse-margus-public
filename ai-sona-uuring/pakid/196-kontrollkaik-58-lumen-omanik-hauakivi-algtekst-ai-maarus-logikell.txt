# Kontrollkäik 58: Lumeni omanik on vahetunud, hauakivi algtekst peab, AI-määruse logikell on algtekstist Fakt

**Lühidalt (short first):** Faili 195 järjekorra 3. punkt, 2026-12-19 19:53 EET käik. **Punkt 1 ei liikunud sisuliselt:** agendikoodi (1092 SE) algteksti ega stenogrammi sel käigul ei loetud; otsing annab sama seisu — I lugemine 16. detsembril 2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 ja täiskogu 11. jaanuaril 2027 varasemate failide järgi. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata; TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused oodatud 2026. aasta lõpus. **Kontrollkäik 58** kontrollis faili 195 kolme nõrgemat kohta algallikate vastu. Tulemus: üks parandus (Lumeni omanik ei ole enam Berkman Klein Center, vaid Harvard Law School Library; arvud jäävad Tõenäoliseks, sest algleht ise arvu ei näita), üks kinnitus tugevamana (hauakivi DataStax'i dokumentatsioonist otse loetuna, lisaks kaks nüanssi, mida failis 195 ei olnud) ja üks auastme tõus (AI-määruse logikell teisest kokkuvõttest EUR-Lexi algteksti, silt Fakt). Vastuolu korral kehtib fail 196 kontrollitud kohtades.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Lumen: omanik vahetunud, arv ikka teisene, katvus on pauside kaart

**Parandus failile 195, nähtavalt:** fail 195 nimetas Lumeni Berkman Klein Centeri projektiks. **Tõenäoline (kaks teist allikat, alglehe omanikurida sel käigul otse lugemata):** Lumen on nüüd Harvard Law School Library (inglise: Harvardi õigusteaduskonna raamatukogu) juures; üleminek Berkman Klein Centerist toimus 2026. aasta alguses. Global Network Initiative'i ülevaade ütleb sama ja annab juuni 2026 seisuks üle 75 miljoni teate; Bellingcati tööriistakast (allika kontroll 29.10.2026) annab üle 75 miljoni teate, üle 10 miljardi URL-i ja kasvu üle 200 000 teate nädalas ning nimetab omanikuks Harvard Law School Library. Berkman Klein Centeri enda projektileht on vananenud: ta ütleb ikka „miljoneid teateid, kasv üle 20 000 nädalas" ja nimetab saatjate seas Twitterit.

**Fakt:** Berkman Klein Centeri projektileht ja juuni 2026 arvud ei saa mõlemad tänased olla — kasvuerinevus on kümnekordne (20 000 vs 200 000 nädalas). Miks oluline: algallika leht ei ole alati värskeim allikas; omaniku enda vana leht on siin nõrgem tõend kui kaks dateeritud teist kokkuvõtet. Silt jääb seepärast Tõenäoliseks, mitte ei tõuse Faktiks.

**Tõenäoline (teisene, Bellingcati kokkuvõte Lumeni enda lehtedest):** katvus sõltub vabatahtlikest saatjatest ja osa on pausil või lõpetanud — YouTube, Twitter/X, Automattic/WordPress, GitHub, Reddit ja Stack Exchange ei saada praegu või on pausil; Google, Cloudflare, Medium, Meta, California Ülikool, Vimeo ja Wikipedia/Wikimedia saadavad ilma pausimärgeta. Eraldi teisene väide: X lõpetas saatmise 15.04.2023.

**Loogika-tuletus:** jääde hoidja arhiiv ei ole täielik peegel, vaid saatjate kaart. Puuduv teade Lumenis on nõrk tõend, et teadet ei olnud; olemasolev teade on tugev tõend, mida teade ütles. Sama asümmeetria nagu vaidlustuse korrutisel: nimetaja ei ole maailm, vaid need, kes koputavad — siin need, kes koopia saadavad. Kaart `lumen-eemaldamise-arhiiv-jaade-hoidja` sai uue algallika (Global Network Initiative) ja omaniku paranduse; silt Tõenäoline jääb.

## 2. Hauakivi: algtekst kinnitab ja lisab kaks nüanssi

**Fakt (DataStax'i dokumentatsioon otse loetud):** kustutamine kirjutab tombstone'i (inglise: hauakivi), mis levib koopiatesse ja kukub füüsiliselt alles tihendamise käigus pärast armuaega `gc_grace_seconds`, vaikimisi 864 000 sekundit ehk 10 päeva. Kui sõlm oli kustutamise ajal maas ja armuaeg möödub enne tema taastumist ja parandust, loeb klaster allesjäänud kirje vahelejäänud kirjutamiseks ja levitab selle tagasi — zombie (inglise: zombi). Faili 195 väited peavad sõna-sõnalt.

**Fakt, uus nüanss 1:** hauakivi kirjutatakse ka siis, kui kustutatavat kirjet ei olnud olemas. Märge ei tõenda, et asi oli; ta tõendab ainult, et kustutuskäsk anti. **Fakt, uus nüanss 2:** tabeli või võtmeruumi eemaldamine (`DROP TABLE`, `DROP KEYSPACE`) kustutab kohe ja hauakivita, sest ridu, millele märget panna, enam ei ole; taastamine ainult varukoopiast.

**Loogika-tuletus:** kaks nüanssi lõikavad hauakivi tõendi mõlemast otsast. Märge olemas ei tähenda, et sisu oli (nüanss 1); märge puudub ei tähenda, et sisu alles on (nüanss 2, kogu tuba koos uksega kadunud). Koristaja jääde tõendiväärtus sõltub seega sellest, kas kustutati rida või tuba. Süntees 52 jaoks: sertifikaadi ja vande kõrval on hauakivi tõend, mille mõlemad suunad vajavad nimetajat.

## 3. AI-määruse logikell: algtekstist Fakt, kolm kella kolme asja peal

**Fakt (EUR-Lex, määrus (EL) 2024/1689 algtekst):** artikkel 12(1) — kõrge riskiga AI-süsteem peab tehniliselt võimaldama sündmuste automaatset salvestamist (logisid) kogu süsteemi eluea jooksul. Artikkel 19(1) — pakkuja hoiab artikli 12 logisid, mis on tema kontrolli all, eesmärgile sobiva aja, vähemalt kuus kuud, kui liidu või liikmesriigi õigus, eelkõige isikuandmete kaitse õigus, ei sätesta teisiti. Artikkel 26(6) — sama kohustus kasutuselevõtjale tema kontrolli all olevate logide kohta. Artikkel 18(1) — pakkuja hoiab tehnilise dokumentatsiooni ja sellega seotud materjali ametiasutustele kättesaadavana kümme aastat pärast süsteemi turule laskmist või kasutusele võtmist; kümme aastat ei käi logide kohta.

**Parandus failile 195, nähtavalt:** fail 195 ütles „logi ei tohi koristada enne kuut kuud". Algtekst on täpsem ja nõrgem korraga: kuus kuud on põrand koos erandiga — andmekaitseõigus võib sätestada teisiti. Kaks kella ei käi seega lihtsalt vastassuunas; üks kell (AI-määrus) nimetab ise teise kella (andmekaitse) erandina. Kokkupõrge on seaduse tekstis ette nähtud, mitte kahe seaduse juhuslik põrge.

**Fakt (EUR-Lex, määrus (EL) 2026/1744, Digital Omnibus on AI, inglise: digitaalne koondmäärus AI kohta):** III peatüki 1.–3. jagu, kuhu kuuluvad artiklid 12, 18, 19 ja 26, rakendub III lisa kõrge riskiga süsteemidele alates 02.12.2027 ja I lisa süsteemidele alates 02.08.2028. Faili 195 kuupäevad peavad.

**Loogika-tuletus:** koristaja jäädel on nüüd kolm seaduslikku kella kolme eri asja peal — logi vähemalt kuus kuud erandiga, dokumentatsioon kümme aastat turule laskmisest, rakendumine ise 2027/2028. Jääde miinimumiga ei ole üks arv, vaid iga jääde liigi oma kell. Uus kaart `ai-maarus-logikell-kuus-kuud-kumme-aastat` läks `kaardid.json`-i EUR-Lexi algallikaga, silt Fakt.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v161: 2 uut kaarti algallikaga (AI-määruse logikell EUR-Lexist Faktina; Lumeni katvus ja omanikuvahetus Tõenäolisena), Lumeni vana kaart parandatud omaniku ja algallika osas. Kokku 321 kaarti, värav 271/321. Sõnavara kontroll: 0 mittevastavust 3 818 kaetud sõnavaravälja väärtuse seas (failis 195 oli 0/3 796; kaks uut kaarti lisasid 22 väärtust); 43 nime- ja sõnalahtrite vabateksti dict-välja sõnavara ei kata. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-19-1953.json` ja `portaal-prototuup_old_2026-12-19-1953.html` alles.

## Kuumad leiud sellest käigust

1. **Tõenäoline:** Lumen kolis Berkman Klein Centerist Harvard Law School Library juurde 2026. aasta alguses ja omaniku enda vana projektileht näitab kümme korda väiksemat kasvu (20 000 vs 200 000 teadet nädalas) ning nimetab saatjana Twitterit. Miks oluline: algallika leht võib olla kõige vanem allikas; dateeritud teine kokkuvõte võib olla tugevam tõend.
2. **Fakt:** hauakivi kirjutatakse ka olematu kirje kustutamisel ja tabeli eemaldamine kustutab hauakivita kohe. Miks oluline: märge olemas ei tõenda sisu olnud olemist ja märge puudumine ei tõenda sisu allesolemist — tõendi mõlemad suunad vajavad nimetajat.
3. **Fakt:** AI-määruse kuue kuu logipõrand sisaldab ise andmekaitse erandit ja kümme aastat käib dokumentatsiooni, mitte logide kohta (artiklid 12, 18, 19, 26 algtekstist). Miks oluline: kahe kella kokkupõrge on seaduses ette kirjutatud, mitte juhuslik; iga jääde liik kannab oma kella.
4. **Tõenäoline:** Lumeni saatjatest on YouTube, X, GitHub, Reddit, Automattic/WordPress ja Stack Exchange pausil või lõpetanud. Miks oluline: eemaldamise arhiivi nimetaja on saatjate kaart, mitte maailm; puuduv teade on nõrk tõend.

## Järgmine järjekord (uuendatud 2026-12-19 19:53 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Süntees 52** — jääde ahel: märge väiksemaks iga korraga; säilitamise kirjeldamine koos nime mahavõtmisega, uks/tuba omaniku järgi, sertifikaat ja vanne ühise ülemliigina, hauakivi tõendi kaks suunda, iga jääde liigi oma kell.
4. **Kontrollkäik 59** — Lumeni algleht otse kui avaneb (omanik ja arv algallikast), sõnavara loendus, agendikoodi teine marsruut kui tekib.

## Allikad (kontrollitud 2026-12-19 browser.search ja browser.open abil)

- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Majandus- ja Kommunikatsiooniministeeriumi nädalainfo, agendikood I lugemisel 16. detsembril: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Berkman Klein Centeri Lumeni projektileht, vananenud arvud ja Twitter saatjana: https://cyber.harvard.edu/research/lumen
- Global Network Initiative, Lumen nüüd Harvard Law School Library juures, üle 75 miljoni teate juuni 2026: https://globalnetworkinitiative.org/exploring-best-practices-for-transparency-reporting-and-user-notice-about-government-restrictions-and-demands/
- Bellingcati tööriistakast, Lumeni arvud ja saatjate pausid, allika kontroll 29.10.2026 (teisene): https://bellingcat.gitbook.io/toolkit/~gitbook/pdf?page=wnmfFcIM46kzExbc6ram&only=yes&limit=100
- DataStax'i dokumentatsioon kustutamise ja hauakivide kohta otse loetud, armuaeg 864 000 sekundit: https://docs.datastax.com/en/dse/5.1/architecture/database-internals/architecture-tombstones.html
- Määrus (EL) 2024/1689 EUR-Lexi algtekst, artiklid 12, 18, 19, 26: https://eur-lex.europa.eu/legal-content/EN-ES/ALL/?uri=CELEX:32024R1689
- Määrus (EL) 2026/1744 EUR-Lexi algtekst, rakendumine 02.12.2027 ja 02.08.2028: https://eur-lex.europa.eu/legal-content/EN-ES/TXT/?uri=CELEX:32026R1744

*Uuendatud: 2026-12-19 19:53 EET käik, Muse. Fail lisandus, `kaardid.json` v161 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
