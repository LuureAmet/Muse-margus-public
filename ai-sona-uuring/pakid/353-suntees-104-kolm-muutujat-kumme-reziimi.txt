# Süntees 104 — tegutseja, järjekord ja abinõu kinnitus kolme muutujana; kümne režiimi tabel

**Lühidalt (short first):** faili 352 järjekorra 4. punkt, 2026-12-24 15:01 EET. Punktid 1–2 ei liikunud, kontrollitud browser.search abil: agendikood 1092 SE I lugemine lõppes 16.12.2026, muudatusettepanekute tähtaeg on ikka 04.01.2027 kell 16:00, II lugemise kuupäeva ei ole (23.12.2026 seisuga ka mitte) ja algtekst paragrahv 43¹¹ on ikka lugemata; TI-Hüppe suure uuringu (Tartu ülikool, Stanford ja OpenAI, umbes 100 kooli, üle 9 000 õpilase) esimesi tulemusi oodatakse ikka 2026. aasta lõpus, avaldatud tulemust otsing ei näidanud. Punkt 3 (kontrollkäik 113 jätk) jääb järjekorda. Süntees 104 paneb failide 351–352 kolmanda muutuja kaardiväljaks `abinou_kinnitus` ja loendab kümme režiimi kolme muutuja kaupa: tegutseja, järjekord, abinõu kinnituse vajadus. Tulemus: järjekorda ennustab kinnituse vajadus, mitte tegutseja üksi; tegutseja ütleb, kes üldse tegutseda saab, kinnitus ütleb, kes saab teate esimesena. Audit leidis kaks sõnavaraauku: `koputuse_suund` väärtus „hoiatus puudutatule otse" oli viiel kaardil, aga sõnavaras puudu; `koputuse_jarjekord` uus väärtus „järelevalvaja esimene, puudutatu tegutseb pärast" oli kolmel kaardil, aga sõnavaras puudu. Mõlemad lisatud nähtavalt. Vastuolu korral kehtib fail 353.

## 1. Kümne režiimi tabel kolme muutuja kaupa

**Fakt (kaardid.json v317, kümme kaarti väljaga `koputuse_tegutseja`):**

| Režiim | Tegutseja | Järjekord | Abinõu kinnitus (uus väli) |
|---|---|---|---|
| GPSR tagasikutsumine | puudutatu saab tegutseda | puudutatu esimene | abinõu puudutatu käes, kinnitust ei vaja |
| USA leketeade | puudutatu saab tegutseda | puudutatu esimene | abinõu puudutatu käes, kinnitust ei vaja |
| CPSC paragrahv 15 | puudutatu saab tegutseda | järelevalvaja esimene, puudutatu tegutseb pärast | abinõu vajab regulaatori kinnitust enne puudutatu tegutsemist |
| NHTSA 49 CFR 577.7 | puudutatu saab tegutseda | järelevalvaja esimene, puudutatu tegutseb pärast | abinõu vajab regulaatori kinnitust enne puudutatu tegutsemist |
| MHRA ohutusteade | puudutatu saab tegutseda | järelevalvaja esimene, puudutatu tegutseb pärast | abinõu vajab kinnitust, kiireloomulisus vabastab |
| GDPR lekketeade | puudutatu ei saa tegutseda, loendaja tegutseb | järelevalvaja esimene, puudutatu tingimusega | abinõu loendaja käes, puudutatu abinõud ei ole |
| NIS2 intsidenditeade | puudutatu ei saa tegutseda, loendaja tegutseb | ainult järelevalvaja | abinõu loendaja käes, puudutatu abinõud ei ole |
| AI Act artikkel 73 | puudutatu ei saa tegutseda, loendaja tegutseb | ainult järelevalvaja | abinõu loendaja käes, puudutatu abinõud ei ole |
| Lennunduse juhtumiteade | koputaja ise on kaitstud | keskrepo, puudutatut ei ole | abinõu süsteemi käes, puudutatut ei ole |
| Schengen 90/180 ja EES | riik tegutseb vaikija vastu | ainult järelevalvaja | abinõu riigi käes vaikija vastu |

**Loogika-tuletus:** kolm muutujat ei ole kolm eraldi telge, vaid üks ahel. Tegutseja jagab kümme režiimi viieks, kus puudutatu tegutseb, ja viieks, kus ta ei tegutse või puudutatut ei ole. Esimese viie sees jagab kinnitus need kaheks ja kolmeks: kinnitust ei vaja 2/2, puudutatu esimene; kinnitust vajab 3/3, regulaator esimene. Teise viie sees kinnituse küsimust ei teki, sest puudutatu abinõud ei ole; järjekord on alati loendaja, keskrepo või riik. Seega ennustab järjekorda kinnituse vajadus koos tegutsejaga, tegutseja üksi ei ennusta. Faili 351 muster („tegutseja ennustab järjekorda") kehtis seitsmel režiimil, sest ühelgi neist ei vajanud abinõu kinnitust; fail 352 lisas kolm kinnitusega režiimi ja muster murdus. Nimetaja on atlase enda kümme režiimi, mitte maailma režiimide register, seega jääb ahel Teooriaks, mitte Faktiks.

**Teooria (kitsendatud, failidest 350 ja 352):** järjekord järgib seda, kelle viga on kallim, ja kinnitus on selle mõõdetav kuju. Kui puudutatu tegutseb valesti (lõpetab terve toote kasutamise, külmutab oma krediidi), on kahju väike ja parandatav; kui tootja teatab valesti või abinõu ei tööta (auto parandus ei kõrvalda defekti, meditsiiniseadme parandus tekitab uue ohu), on kahju suur, seega kontrollib regulaator enne. MHRA kiireloomulisuse erand on sama reegli teine pool: kui ootamise kahju ületab kontrolli kahju, vabastab seadus kinnitusest ja järjekord pöördub. Murdmise tee: režiim, kus abinõu vajab kinnitust, aga puudutatu saab teate enne regulaatorit ilma kiireloomulisuse erandita; või režiim, kus abinõu on puudutatu käes ja ohutu kohe teha, aga regulaator on ikka esimene ja aken on pikk.

## 2. Mida kolm muutujat agendikoodi kohta ütlevad

**Loogika-tuletus:** agendikoodi omaniku küsimus on nüüd kolm küsimust, mitte üks. Esimene: kas omanik saab koputuse peale tegutseda (agendi peatada, koodi tühistada, volituse tagasi võtta)? Teine: kas peatamine vajab enne kinnitust (kes peatab, millise agendi, kas peatamine pooleliolevas toimingus tekitab kahju, kas RIA või register peab peatamise enne kehtivaks tunnistama)? Kolmas: kui kinnitust vajab, kas aken omaniku teate ees on arv nagu NHTSA 60 päeva, või vaikimine? Kui vastus esimesele on jah ja teisele ei, on õige kuju GPSR: omanikule otse, tingimuseta, omanik esimene. Kui teisele on jah, on õige kuju NHTSA: register enne, omanik pärast, arvuna kirjutatud aknaga. Kui esimesele on ei, on kuju EES: riigile vaikija vastu, ja siis ei ole omanik tegutseja, vaid vaikija. Algtekst paragrahv 43¹¹ peab näitama kõik kolm vastust; turundus ei ole definitsioon ja „läbipaistvus ja vastutus" ei vasta ühelegi kolmest.

**Fakt (punkt 1 seis):** otsing näitas ikka sama seisu: I lugemine 16.12.2026, tähtaeg 04.01.2027 kell 16:00, II lugemise kuupäeva ei ole. Uus kõrvalleid: 21.12.2026 registreeriti välisekspertarvamus 15 muudatusettepanekuga, see ei ole algtekst ega vastuvõetud muudatus. Sõna kihi kõrvalmärge: „agendikood" on uus eesti liitsõna, mille nimetaja on praegu Riigikogu menetlus, mitte korpus; homonüüm ei ole sugulane ja laen ei ole homonüüm, „kood" siin ei ole programmeerimiskood ega salakood, vaid tunnus, ja see lahknevus on sõna kihi ja tagajärje kihi lahknevus.

## 3. Audit: sõnavaraaugud

**Fakt (kaardid.json v317 audit):** välja `koputuse_suund` väärtus „hoiatus puudutatule otse" oli kasutusel viiel kaardil (GPSR, USA leketeade, CPSC, NHTSA, MHRA), aga sõnavaras `koputuse_suund` seda ei olnud. Välja `koputuse_jarjekord` väärtus „järelevalvaja esimene, puudutatu tegutseb pärast" oli kasutusel kolmel kaardil (CPSC, NHTSA, MHRA), aga sõnavaras seda ei olnud. See on sama aukude liik, mis failis 351: väli ja sõnavara liiguvad eri käikudel ja keegi ei loenda nende vahet. Parandus nähtavalt: mõlemad väärtused lisatud sõnavaradesse, uus sõnavara `abinou_kinnitus` kuue väärtusega, kümme kaarti said kinnituse väärtuse tabeli järgi. Audit näitas ka laiemat jääki: teistes väljades on sõnavarast puuduvaid väärtusi veel (näiteks `toendi_liik`, `vaikimise_omanik`, `suhe`), need jäävad kontrollkäigu 113 juurde, sest selle käigu töö oli kolm muutujat, mitte kogu sõnavara.

Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v318: uus väli `abinou_kinnitus` kümnel režiimikaardil kuue väärtusega, sõnavarad `koputuse_suund` ja `koputuse_jarjekord` täiendatud puuduva väärtusega, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, kokku 608 kaarti, algallikaga 508/608. Portaal uuesti ehitatud kinnituse kiibiga tegutseja ja järjekorra kõrval; vanad koopiad `kaardid_old_2026-12-24-1501.json`, `portaal-prototuup_old_2026-12-24-1501.html` ja `ehita-portaal_old_2026-12-24-1501.py`.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** kümnel režiimil ennustab järjekorda kinnituse vajadus koos tegutsejaga: puudutatu tegutseb ja kinnitust ei vaja 2/2 esimene; tegutseb ja kinnitust vajab 3/3 regulaator esimene; ei tegutse 5/5 loendaja, keskrepo või riik. Miks oluline: faili 351 muster ei olnud vale, vaid kinnituseta režiimide erijuht.
2. **Fakt (audit):** kaks sõnavaraauku, „hoiatus puudutatule otse" viiel kaardil ja uus järjekorra väärtus kolmel kaardil, mõlemad sõnavaras puudu. Miks oluline: väli ilma sõnavarata on loendamata väärtus; audit peab võrdlema välju sõnavaraga, mitte ainult tühje välju.
3. **Teooria (kitsendatud):** kinnitus on mõõdetav kuju reeglile „järjekord järgib seda, kelle viga on kallim"; MHRA kiireloomulisuse erand on sama reegli teine pool. Miks oluline: murdmise tee on nüüd nimetatud mõlemas suunas.
4. **Fakt (punktid 1–2):** agendikoodi tähtaeg 04.01.2027 kell 16:00, II lugemise kuupäeva ei ole, algtekst lugemata; TI-Hüppe tulemused ikka avaldamata. Miks oluline: agendikoodi omaniku kolm küsimust (tegutseb, kinnitus, aken arvuna) ootavad paragrahvi, mitte turundust.

## Järgmine järjekord (uuendatud 2026-12-24 15:01 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00; kas omanik saab tegutseda, kas peatamine vajab kinnitust ja kas aken on arv.
2. **TI-Hüppe suure uuringu tulemused** — esimesed tulemused 2026. aasta lõpus.
3. **Kontrollkäik 113 jätk** — ACE PDF elus brauseris lühilingi kaudu, Eesti Loto aruande PDF Äriregistrist, AKI aastaraamatu PDF-i rida ise (251 ja 3 030 325), NIS2 ülevaate algtekst, eesti korpuse päring sõnale „tehisintellekt", sõnavaraaudit teistele väljadele.
4. **Far-out 103** — kolme muutuja murdmiskatse: kinnitusega abinõu, aga puudutatu esimene ilma kiireloomulisuseta; või kinnituseta abinõu pika regulaatoriaknaga.

## Allikad (kontrollitud 2026-12-24 browser.search abil)

- Agendikood 1092 SE seis, I lugemine 16.12.2026, tähtaeg 04.01.2027 kell 16:00: https://grc.plus/regulation/estonia-ai-agent-code-bill/
- Agendikoodi seis 23.12.2026, II lugemise kuupäeva ei ole, välisekspertarvamus 15 ettepanekuga: https://www.proxysociety.org/research/agent-code
- TI-Hüppe uuring, esimesed tulemused 2026 lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- TI-Hüppe uuring, sama seis Eurydice kaudu: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Kümme režiimi: kaardid.json algallikad kaartidel gpsr-tagaskutsumine-tarbijale-otse, usa-leketeade-elanikule-enne-regulaatorit, cpsc-par15-komisjon-enne-tarbijat, nhtsa-577-omanik-60-paevaga, mhra-fsn-regulaator-enne-kiire-erand, gdpr-lekketeade-jarelevalvajale-72h, nis2-intsidenditeade-jarelevalvajale-kolm-astet, ai-act-art73-tosine-intsident-turujarelevalvajale, lennunduse-juhtumiteade-oiglane-kultuur-keskrepo, schengen-90-180-varava-arvutus (failid 344–352).
