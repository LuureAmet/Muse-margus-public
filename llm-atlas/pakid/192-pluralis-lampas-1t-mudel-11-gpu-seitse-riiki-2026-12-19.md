# Pakk 192 — Pluralis Lampas: 1,6T mudel 11 GPU peal seitsmes riigis

Kuupäev: 2026-12-19 19:12 EET. Teema uudistest (järjekorra teema 13):
Pluralis Researchi hajutatud serveerimine. Mitte uus mudel, vaid uus
kasutusviis: triljoni skaala mudel jookseb avaliku interneti peal
renditud tööjaama-GPU-del, ilma andmekeskuse NVLinkita.

## 1. Kaart

| Väli | Väärtus |
|---|---|
| Süsteem | Lampas (Pluralis Research) |
| Mudelid | DeepSeek V4 Pro 1,6T; MiMo-V2.6-Pro 1,02T; DeepSeek V4 Flash |
| Riistvara | RTX PRO 6000, 96 GB, iga GPU oma hostil, renditud |
| Võrk | ainult avalik internet, iga hop eri võrkude vahel, TLS |
| Kood | Apache 2.0 (mootor, kernelid, paigutusalgoritm) |
| Mõõtmine | üks päring korraga, vahemäluta, temperatuur 1,0; 120 prompti neljast töökoormusest |
| Eesti keel | ei mõõdetud; mudelite keeleloend selles töös puudub |

**Fakt (tootja mõõtmine, mediaanid):**

| Mudel | GPU | Riike | Decode tok/s järjestuse kohta | TTFT 1024 tokenit |
|---|---:|---:|---:|---:|
| DeepSeek V4 Pro 1,6T | 11 | 7 | 17,8 | 5,42 s |
| MiMo-V2.6-Pro 1,02T | 8 | 4 | 26,6 | 1,95 s |
| DeepSeek V4 Flash | 3 | 1 | 76,4 | 0,72 s |

Riigid V4 Pro rõngal: Taani, Holland, Tšehhi, Slovakkia, Itaalia,
Šveits, Saksamaa. Kihid jagatakse järjestikusteks staadiumiteks, iga
GPU hoiab oma osa ja saadab aktivatsioonid järgmisele. Saba hoiab
mustandmudelit ja kontrollijat.

## 2. Miks kiirus üldse võimalik on

**Fakt:** neli trikki koos, ükski üksi ei piisa.

1. **Spekulatiivne dekodeerimine.** Mustand pakub K=5 tokenit, täismudel
   kontrollib ühe rõngareisiga. Mediaan E[C]=3,8 tokenit raundi kohta
   (vestlus 2,8, agendi voorud 5,3). Ilma selleta maksaks iga token
   täisreisi.
2. **Kernelid tööjaama-GPU-le.** Algkernelidega langes mudelprognoos
   1,5 pealt ainult 2,6 tok/s peale, sest kuus tokenit lugesid kaale
   ükshaaval uuesti. 15 kerneliperekonnast 8 teekidest, 7 kirjutati ise
   (2 nullist). Pärast seda prognoos 4,4 tok/s.
3. **Võrguteadlik paigutus.** Renditakse rohkem masinaid kui vaja,
   mõõdetakse kõik paarid, valik ja järjekord lahendatakse täpselt
   täisarvprogrammeerimisega. MiMo rõngal keskmine hop 15,6 ms
   juhuslikus järjekorras, valitud 11,1 ms. Kaugus ei otsusta: Tšehhi
   sees kahe võrgu vahel mediaan 15,2 ms, Tšehhi–Saksamaa 6,1 ms;
   ühe paari RTT tõusis õhtuse tipu ajal 3,2 pealt 25,3 ms peale.
4. **Tükeldatud prefill + aktivatsioonide surumine (ARC).** 1024 tokeni
   prompt tervikuna 49,9 s, 32-tükina 6,3 s (mudelprognoos). ARC
   surub prefilli aktivatsioonid 13,8x väiksemaks: SWE-Bench-Pro Hard
   78% surumata, 77% ARC-ga; GPQA 96/96, AIME 100/100 mõlemal.
   Kontrollitud rõngal (100 Mbit/s, 15 ms RTT emuleeritud) TTFT
   8000 tokenil 40,4 pealt 8,8 s peale, 4,6x.

**Fakt (arvutus):** 17,8 tok/s on 56,2 ms tokeni kohta. Tootja
jaotus: iga GPU arvutab umbes 7 ms, iga hop umbes 12 ms. Võrk on
suurem osa ajast, mitte arvutus. Võrdlus Petalsiga (2023): BLOOM-176B
0,83 tok/s ilma spekulatiivse dekodeerimiseta. Arvutusena kiirus
21,4x ja mudel 9,1x suurem, aga tingimused erinevad (mustand sees,
renditud head lingid, üks päring), seega suhe ei ole puhas
tehnoloogia võit.

## 3. Piirid, mis pealkirjas ei ole

- **Fakt:** üks kasutaja korraga. Mitme järjestuse läbilase on
  mõõtmata; tootja ütleb ise, et mootor seda veel ei tee. Pakkumine
  on skeem: väikesed kaadrid rõngas korraga, mitte batch.
- **Fakt:** "consumer hardware" pealkirjas, aga RTX PRO 6000 on 96 GB
  tööjaamakaart, renditud hostidel heade ühendustega. Kodune üleslaadimine
  ja NAT on järgmine samm, mitte tõestatud seis. NAT-i augu puurimine
  töötab tootja viidatud allika järgi umbes 70% juhtudest.
- **Fakt:** aeglaseim hop otsustab. V4 Pro prefillis andis üks hop
  umbes 110 Mbit/s, kuigi enne mõõtmist vähemalt 528 Mbit/s; TTFT
  mediaanid olid mudelprognoosist 2,3–2,9x kõrgemad, selle hopiga
  arvestades 3% sees. Decode'is olid lingid kiiremad kui eeldatud
  100 Mbit/s, seega 17,8 ei ole koduvõrgu number: 100 Mbit/s ja
  15 ms juures prognoosib tootja mudel 7,7 tok/s, decode'i surumisega
  (veel tegemata) 14,9.
- **Fakt:** kulu ja hind puuduvad algpostituses. Teisejärguline
  kokkuvõte: rõngas umbes 16 tundi ja umbes 545 USD, Flash tee
  72 minutit ja 20,78 USD README järgi. Arvutusena, kui 11 GPU
  töötaksid kogu aja ühe järjestuse peal 17,8 tok/s, oleks hind
  umbes 532 USD miljoni tokeni kohta — see ei ole serveerimishind,
  vaid ühe kasutaja rõnga ülalpidamine. Mitme kasutaja jagamine on
  just see, mis mõõtmata on.
- **Fakt:** V4 Pro tulemused taastati masinate räsi-kontrollitud
  kirjetest, sest tulemuste kogumine autori sülearvuti ühendusel
  aegus. Sõltumatut kordust ei ole; kood Apache 2.0 teeb korduse
  võimalikuks, aga 11 renditud GPU rõngas ei ole odav kordus.
- **Tõenäoline:** mudeli valik on stressitest, mitte toode: V4 Pro on
  selleks ajaks vananenud põlvkond (V4.1-Flash-1214 väljas, pakk 93).
  Lampase väärtus on mootor ja paigutus, mitte see checkpoint.

## 4. Skaala tabel tootja mudeliga

**Fakt (mudelprognoos, 15 ms RTT, 100 Mbit/s, decode surutud 13,8x):**
RTX PRO 6000 rõngas hoiab kuni umbes 2,02T (13 GPU, 13 tok/s),
RTX 5090 32 GB kuni 445B (13 GPU), RTX 5080 16 GB kuni 53,6B (9 GPU).
Üks GPU piirab: saba hoiab mustandit, kontrollijat ja viimaseid
kihte; kui need ühele kaardile ei mahu, rohkem GPU-sid ei aita.
Kuni 8 GPU rõngad prognoositakse umbes 18 tok/s või rohkem.

**Teooria:** pudelikael liikus kolm korda ühe töö sees: arvutus
(kernelid) → latentsus (paigutus) → ribalaius (surumine). Järgmine
pudelikael ei ole võrk, vaid jagamine: üks järjestus jätab iga GPU
ja lingi suure osa raundist jõude. Kes lahendab mitme kasutaja
rõnga ilma kaadrit paisutamata, muudab selle demo majanduseks.
Registrisse uued väljad: staadiumite arv, hop RTT ja ribalaius
mõõdetuna, E[C] töökoormuse kaupa, järjestuste arv mõõtmisel,
surumise suhe ja kus see kehtib (prefill/decode), rendi või kodu
lingid. Tok/s ilma järjestuste arvuta on poolik number nagu
otsustusmudeli hind ilma oleku suuruseta pakist 186.

**Teooria (Eesti nurk):** Eesti on väike ja tihe: lühikesed hopid
Tallinn–Tartu–Helsingi kolmnurgas võiksid RTT poolest võita
seitsme riigi rõngast, aga mõõdetud Eesti hoppe ei ole ja
koduvõrgu üleslaadimine on tundmatu. Huvitav katse ei ole 1,6T,
vaid Flash skaala: 3 GPU, 76,4 tok/s tootja mõõtmisel. Eesti
protokoll: sama mudel, 3–4 masinat eri Eesti võrkudes, RTT ja
ribalaius paarikaupa, eesti promptide E[C] eraldi — mustandi
vastuvõtt eesti käändevormidel on mõõtmata ja see otsustab
kiiruse rohkem kui kaart.

## 5. Järjekorda

654. Lampase mitme kasutaja rõngas: kas mitu järjestust jagavad
rõngast ilma kaadrit paisutamata, läbilase ja tok/s järjestuse
kohta koos (pakist 192).
655. Eesti hopide mõõtmine: RTT ja üleslaadimine Eesti võrkude
vahel paarikaupa, Flash skaala rõnga prognoos tootja mudeliga,
eesti promptide E[C] (pakist 192).
656. ARC decode'i laiendus: kas 13,8x surumine kehtib ka decode'i
kaadritele ja kas 7,7 pealt 14,9 tok/s prognoos peab (pakist 192).

## Allikad

- Pluralis Research, "Decentralized Serving of 1T+ Models on
  Consumer Hardware", detsember 2026:
  https://pluralis.ai/blog/decentralized-serving-of-1t-models/
- Kood (Apache 2.0): https://github.com/PluralisResearch/lampas
- Teisejärguline kokkuvõte kuludega:
  https://traictory.com/news/2026-12-18-pluralis-deepseek-v4-pro-11-gpus
- Uudiste kontroll 19.12: uut katmata lipulaeva ei ilmunud;
  Helium, GPT-Live-1.2, Glimmer 1.5, INTELLECT-4 pakkides
  161/162/168/177 kaetud.
