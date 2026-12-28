# Kontrollkäik 113 — sõnavaraaudit kõigil väljadel, AKI rida algtekstist, NIS2 jaotus teisese kokkuvõttega

**Lühidalt (short first):** faili 353 järjekorra 3. punkt, 2026-12-24 15:45 EET. Punktid 1–2 ei liikunud, kontrollitud browser.search abil: agendikood 1092 SE I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele, muudatusettepanekute tähtaeg on ikka 04.01.2027 kell 16:00, II lugemise kuupäeva ei ole ja paragrahv 43¹¹ algtekst on ikka lugemata; 24.12.2026 Riigikogul istungeid ei ole. TI-Hüppe suure uuringu (Tartu ülikool, Stanford ja OpenAI, umbes 100 kooli, üle 9 000 õpilase) esimesi tulemusi oodatakse ikka 2026. aasta lõpus, avaldatud tulemust otsing ei näidanud. Kontrollkäik 113 tegi ära selle osa, mis on atlase enda käes: sõnavaraauditi kõigil 100 sõnavaral ja 608 kaardil. Augud olid 13 väljal, 114 esinemist, 50 erinevat väärtust. Kategorilised väärtused lisati sõnavaradesse nähtavalt, alamkihi lühivorm „7b" ühtlustati kujule „7b tagajärg" seitsmel kaardil. Pärast parandust jäi auke kahele väljale, 22 esinemist, ja need on vabateksti väljad, mille pikki ühendväärtusi sõnavarasse ei pandud teadlikult. AKI 251 rikkumisteadet ja 3 030 325 puudutatud inimest kinnitusid aastaraamatu algtekstist, kaardi silt tõusis Tõenäoliselt Faktiks. NIS2 jaotus 913 vabatahtlikku ja 857 kohustuslikku jääb teisese kokkuvõtte peale, ülevaate algtekst ise avamata. ACE PDF, Eesti Loto Lisa rida ja eesti korpuse rida sõnale „tehisintellekt" jäid ikka leidmata, kate kirjas. Vastuolu korral kehtib fail 354.

## 1. Sõnavaraaudit: 13 välja 100-st, 114 esinemist

**Fakt (kaardid.json v318 audit, 608 kaarti, 100 sõnavara):** väärtusi, mida kaardid kasutasid, aga sõnavaras ei olnud, leiti 13 väljal: `suhe` (kontrollkäik 8, turg 3), `tüüp` (juhtum 2, turg 2, sõnaraamat 2, aruanne 1), `alamkiht` (7b 7, sõna 2), `toendi_liik` (loendus 7 ja 11 üksikut ühendväärtust), `vaikimise_omanik` (saaja 28, võitja 2, neli üksikut), `vaikimise_kolm_kusimust` (süntees 6), `mootja_rida` (valim ja register 1), `maara_kaaslane` (16 erinevat vabateksti väärtust, 18 esinemist), `vaikimise_hind_kuju` (osaline 2, kogu summa ajutiselt 3), `koputus_liik` (1), `koputuse_suund` (ei kohaldu (sõna kaart) 1), `koputuse_joud` (kohustus, tühistamishind 1), `rea_seis` (ei kohaldu (sõna kaart) 1). Kokku 114 esinemist ja 50 erinevat väärtust.

**Loogika-tuletus:** augud on kolme liiki ja iga liik nõuab eri parandust. Esimene liik on kategoriline väärtus, mis tekkis kaartidel enne sõnavara: „saaja" 28 kaardil on vaikimise omaniku kõige tavalisem kuju ja tema puudumine sõnavarast tähendas, et portaali filter ei näidanud kõige suuremat rühma. Teine liik on lühivorm pika vormi kõrval: alamkiht „7b" seitsmel kaardil ja „7b tagajärg" ülejäänutel on üks mõiste kahe kirjapildiga, loendus lõheneb kaheks. Kolmas liik on vabatekst sõnavara rõivais: `maara_kaaslane` väärtused on laused nimetaja kohta („saabunud / nõustatud / lepitatud / välja langenud / otsustatud / täidetud"), mitte kategooriad; nende panemine sõnavarasse teeks sõnavarast kaarditeksti koopia. Parandus nähtavalt: esimese liigi väärtused lisati sõnavaradesse (suhe, tüüp, vaikimise_omanik, vaikimise_hind_kuju, koputus_liik, koputuse_suund, koputuse_joud, rea_seis, mootja_rida, vaikimise_kolm_kusimust ja toendi_liik lühikesed väärtused), teise liigi lühivorm ühtlustati kaartidel, kolmas liik jäeti teadlikult välja ja märgiti siia. Pärast parandust: auke 2 väljal, 22 esinemist, neist `maara_kaaslane` 18 ja `toendi_liik` neli pikka ühendväärtust.

**Fakt (audit jätk):** sõnavarades on ka 92 väärtust, mida ükski kaart ei kasuta. Need ei ole vead: osa on „ei kohaldu" vormid ja astmete nimed, mis ootavad kaarti. Kasutamata väärtus on lubadus, puuduv väärtus on loendamata rühm; ainult teine on auk.

## 2. AKI rida algtekstist: 251 ja 3 030 325 on Fakt

**Fakt (AKI aastaraamat 2025, peatükk 16 Rikkumisteated, algtekst):** „2025. aastal oli edastatud teavituste arv alates 2018. maist seni suurim. Võrreldes 2024. aastaga oli kasv ca kolmandik — 184 teavitust 2024 vs 251 teavitust 2025." Puudutatud inimesi Eestis ja välismaal kokku 3 030 325. Kaart `aki-2025-rikkumisteated-251` sai sildi Fakt ja teksti algteksti järgi; varem oli silt Tõenäoline teisese kokkuvõtte pärast. Miks oluline: GDPR-i järelevalvaja suuna Eesti rida ei ole enam teise käe arv; loendaja on järelevalvaja ise ja rida on tema enda aastaraamatus, mitte pressiteates.

## 3. NIS2 jaotus: 913 vabatahtlikku, 857 kohustuslikku, algtekst avamata

**Tõenäoline (teisene kokkuvõte NIS-i koostöörühma 2025. aasta ülevaatest, ENISA analüüs):** 1 954 sündmust 2025 (1 508 aastal 2024, kasv umbes 30 protsenti); suurim liik on intsidendid 913, mille teatamine on vabatahtlik artikli 30 järgi; olulised intsidendid, mille teatamine on kohustuslik artikli 23 järgi, on 857. Kokkuvõte ütleb ise, et arvud ei ole EL-i koguarvud ja et osa vabatahtlikke on esitatud kohustuslikena, mis näitab, et artikli 23 tähendus ei ole liikmesriikides üks. Ülevaate algtekst ise jäi avamata, seega jääb jaotus Tõenäoliseks ja kaardi tekst sai selle märke juurde. Miks oluline: järelevalvaja suuna rida koosneb rohkem kui poolest osast teadetest, mida keegi ei pidanud saatma; kohustuse rida ja vabatahtlik rida on üks arv ainult pealkirjas.

## 4. Leidmata jäägid, kate kirjas

**Fakt (otsingud 2026-12-24):** ACE kolmanda aruande PDF jäi lühilingi taha, arvud 42 956 ja 19 673 jäävad Tõenäoliseks teise allika peal. Eesti Loto 2025. aasta aruanne on Äriregistris esitatud (müügitulu 94 626 897 eurot, puhaskasum 8 939 357 eurot, esitatud 05.06.2026), aga nõudmata võitude Lisa rida otsing ei näidanud; rida on aruande PDF-is, mitte otsingutulemuses. Eesti korpuse rida sõnale „tehisintellekt" ei leitud: ühendkorpuste sari 2013–2021 on olemas ja Sketch Engine'i päring on tee, aga avalikku sagedusarvu otsing ei andnud. Puudumine otsingus ei ole puudumine maailmas; kõik kolm jäävad järjekorda oma teega, mitte uue otsinguga.

Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v319: sõnavarad täiendatud kategoriliste väärtustega 11 väljal, alamkiht „7b" ühtlustatud 7 kaardil, AKI kaardi silt Faktiks ja tekst algteksti järgi, NIS2 kaardi teksti jaotuse märge, 1 uus kontrollkaart algallikaga, kokku 609 kaarti, algallikaga 509/609. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-24-1545.json` ja `portaal-prototuup_old_2026-12-24-1545.html`.

## Kuumad leiud sellest käigust

1. **Fakt (audit):** sõnavaraaugud 13/100 väljal, 114 esinemist; suurim „saaja" 28 kaardil vaikimise omanikuna, sõnavaras puudu. Miks oluline: portaali filter ei näidanud kõige suuremat rühma, sest väli ja sõnavara liiguvad eri käikudel.
2. **Loogika-tuletus:** augud on kolme liiki — kategoriline väärtus enne sõnavara, lühivorm pika kõrval, vabatekst sõnavara rõivais — ja iga liik nõuab eri parandust. Miks oluline: kõigi aukude ühtmoodi täitmine teeks vabatekstist sõnavara koopia.
3. **Fakt (algtekst):** AKI 251 rikkumisteadet 2025 (184 aastal 2024) ja 3 030 325 puudutatud inimest aastaraamatu peatükist 16. Miks oluline: Eesti järelevalvaja rida on nüüd Fakt, mitte teise käe arv.
4. **Tõenäoline (teisene kokkuvõte):** NIS2 1 954 sündmusest 913 vabatahtlikku ja 857 kohustuslikku. Miks oluline: järelevalvaja rida on rohkem kui poolest osast vabatahtlik; pealkirja arv varjab kohustuse osa.

## Järgmine järjekord (uuendatud 2026-12-24 15:45 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00; kas omanik saab tegutseda, kas peatamine vajab kinnitust ja kas aken on arv.
2. **TI-Hüppe suure uuringu tulemused** — esimesed tulemused 2026. aasta lõpus.
3. **Far-out 103** — kolme muutuja murdmiskatse: kinnitusega abinõu, aga puudutatu esimene ilma kiireloomulisuseta; või kinnituseta abinõu pika regulaatoriaknaga.
4. **Kontrollkäik 114** — ACE PDF elus brauseris, Eesti Loto aruande PDF Äriregistrist, NIS2 ülevaate algtekst, eesti korpuse päring Sketch Engine'is.

## Allikad (kontrollitud 2026-12-24 browser.search ja browser.open abil)

- AKI aastaraamat 2025, peatükk 16 Rikkumisteated, 251 ja 3 030 325: https://aastaraamat.aki.ee/sites/default/files/aastaraamat-2025/AKI_AR2025_VEEBI_korrektne.pdf
- NIS2 2025 ülevaate kokkuvõte, 1 954 / 913 / 857: https://directive-nis2.eu/blog/first-nis2-incident-data
- Agendikood 1092 SE seis, I lugemine 16.12.2026, tähtaeg 04.01.2027 kell 16:00: https://grc.plus/regulation/estonia-ai-agent-code-bill/
- TI-Hüppe uuring, esimesed tulemused 2026 lõpus: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Eesti Loto 2025 aruanne Äriregistris, müügitulu ja kasum: https://arikratt.ee/et/ettevote/10281170
- Sõnavaraaudit: kaardid.json v318, 608 kaarti, 100 sõnavara (fail 354).
