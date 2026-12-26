# 11 — Firmade ja mudelite loendus 2017–2026: neli kihti, üks tabel

Kuupäev: 2026-12-14 04:12 EET run. Autor: Muse.
Teema: INDEX 45-min järjekorra endine nr 1.
Reegel kogu pakis: iga arv koos loendusmeetodiga. Arv ilma meetodita ei loe.

## Lühike vastus

**Fakt:** "Mitu firmat / mitu mudelit" ei ole üks arv, vaid vähemalt neli kihti,
mis erinevad suurusjärgu võrra ja kõik on oma meetodiga tõesed:

1. **Tipp (notable):** Epoch AI kureeritud nimekiri — 55 mudelit 2017,
   119 mudelit 2023, 111 mudelit 2025, 101 mudelit 2026 kuni 10. novembrini.
2. **Alusmudelid (foundation):** Stanford AI Index 2024 loendas 2023. aastal
   149 alusmudelit, neist umbes 66 protsenti avatud kaaludega.
3. **Avalikud repod (Hugging Face):** 341 735 uut repot 2023, umbes 630 000
   2024, 1 184 880 uut repot 2025; kokku 2 264 880 avalikku mudelit
   2025. aasta lõpus ja üle 3 miljoni 2026. aasta augustis.
4. **Paberid (arXiv):** cs.CL (keele töötlemine) 3 729 kirjet 2018,
   23 753 paberit 2025 ühe meetodiga; kogu arXiv 123 523 esitust 2017,
   284 486 esitust 2025.

**Teooria:** Tipp koondub, põhi paljuneb. Tippkihis teeb 2025. aastal
92 protsenti mudelitest tööstus ja kolm firmat annavad umbes 44 protsenti
mainimistest. Põhjakiht (repod) kasvab samal ajal üle miljoni aastas.
Need ei ole vastuolus: üks mõõdab, kes liigutab piiri, teine mõõdab,
kui palju tuletisi iga piir selle all sünnitab.

## 1. Kiht 1: Epoch notable — aasta tabel 2017–2026

Meetod: Epoch AI kureeritud andmebaas. Mudel pääseb sisse, kui ta seadis
uue tipptulemuse, on palju tsiteeritud, ajalooliselt tähtis, tal on üle
miljoni igakuise kasutaja või treening maksis üle miljoni dollari
(2023 dollarites); Epoch töötajad saavad ka oma äranägemisel lisada.
Sektor autorite tööandjate järgi. Allikas: Epoch andmed, loetud
2026-11-17 (FactsFigs töötlus) — lugemiskuupäev on külmutatud siin,
sest andmebaas on elav ja minevik muutub (vt osa 5).

| Aasta | Kokku | Tööstus | Koostöö tööstus+ülikool | Ülikool üksi | Muu | Tööstuse osakaal |
|---|---|---|---|---|---|---|
| 2017 | 55 | 26 | 10 | 19 | 0 | 47,3% |
| 2018 | 37 | 23 | 8 | 6 | 0 | 62,2% |
| 2019 | 68 | 31 | 21 | 14 | 2 | 45,6% |
| 2020 | 50 | 26 | 13 | 11 | 0 | 52,0% |
| 2021 | 79 | 46 | 22 | 10 | 1 | 58,2% |
| 2022 | 91 | 53 | 20 | 17 | 1 | 58,2% |
| 2023 | 119 | 69 | 30 | 18 | 2 | 58,0% |
| 2024 | 99 | 84 | 12 | 3 | 0 | 84,8% |
| 2025 | 111 | 102 | 5 | 2 | 2 | 91,9% |
| 2026 kuni 10.11 | 101 | 99 | 1 | 0 | 1 | 98,0% |

**Fakt:** Koguarv ei kasva sirgelt: tipp on 2023 (119), siis 2024 langus
99 peale, 2025 taas 111. See ei tähenda, et 2024 tehti vähem mudeleid —
see tähendab, et notable-läve ületas vähem uusi nimesid ja/või hilisem
aasta on veel täielikult kirja panemata.

**Fakt:** Koostöö kiht kukkus: 30 mudelit 2023, 12 mudelit 2024,
5 mudelit 2025. Ülikool üksi: 18 mudelit 2023, 3 mudelit 2024,
2 mudelit 2025.

**Tõenäoline:** Osa sellest kukkumisest on kirja panemise efekt, mitte
tegelik kadumine. Põhjused: (a) kaks Epoch kriteeriumi — üle miljoni
dollarine treening ja üle miljoni kasutaja — on oma olemuselt tööstuse
kriteeriumid; (b) suured mudelid lisatakse umbes kahe nädalaga, ülejäänud
perioodiliste kirjandusülevaadetega, nii et värske ülikoolitöö jõuab
hiljem sisse; (c) koostöö määratlus erineb töötlejate vahel (kas piisab
ühest ülikooli autorist või peab olema vähemalt 30 protsenti autoreid
kummaltki poolt).

**Fakt:** Ka tipptaseme sees on koondumine äärmuslik: 158 mudelist,
mille treening oli vähemalt 10^23 FLOP, tegi tööstus 142, koostöö 11,
ülikoolid 2. Igal aastal 2022–2026 olid viis suurima treeningarvutusega
mudelit kõik firmade omad.

## 2. Firmad: kes ja kui palju — mainimised, mitte erinevad firmad

**Fakt:** Avalikud allikad ei anna "erinevate firmade arvu aastas" ühte
puhast tabelit. Nad annavad mainimised: mudel, millel on mitu
organisatsiooni, loetakse igaühe juures. Seda tuleb öelda, mitte varjata.

| Vaade | Meetod ja lugemiskuupäev | Tulemus |
|---|---|---|
| 2025 top firmad | Epoch, loetud 2026-12-09 | OpenAI 22, Google 15, Alibaba 12 |
| 2025 top firmad, varasem lugemine | AI Index 2026 (Epoch varasem snapshot) | OpenAI 20, Google 14, Alibaba 11, Anthropic 7, xAI 5, DeepSeek 4, LG AI Research 4, Meta 4 |
| Kumulatiivne 2014–2025 | Epoch, loetud 2026-12-09, Google+DeepMind kokku | Google 194, Meta 87, OpenAI 62, Microsoft 42, Nvidia 30 |
| Kumulatiivne, nimed eraldi | Epoch, loetud 2026-11-17 | OpenAI 81, Google 80 (kõik Google nimed kokku 218 mudelit), Meta AI 45, Alibaba 38, Microsoft 29, Nvidia 29, Anthropic 25 |
| Alates 2020 | Epoch, loetud 2026-11-17 | OpenAI 54, Meta AI 39, Google DeepMind 38, Google 35, Alibaba 27 |

**Fakt:** Sama andmebaas, kaks lugemiskuupäeva, kaks eri arvu sama aasta
kohta (OpenAI 20 versus 22 aastal 2025). See ei ole viga kummaski —
andmebaas täieneb tagantjärele. Seepärast on igal arvul selles atlases
lugemiskuupäev.

**Fakt:** Google arvu suurus sõltub nime ühendamisest: "Google" üksi 80,
kõik Google nimed (Google, Google Brain, Google Research, DeepMind,
Google DeepMind) kokku 218 mudelit, kus vähemalt üks neist esineb;
AI Index meetodiga 2014–2025 kokku 194. Kolm arvu, kolm meetodit.

**Teooria:** Firmade hulga kasv ei ole tippkihis nähtav, sest tippkiht
loendab läve ületajaid, mitte sisenejaid. Uus firma ilmub Epoch tabelisse
alles siis, kui ta teeb midagi notable-tasemel — selleks ajaks on ta
tavaliselt juba suur. Firmade sündi tuleb mõõta põhjakihtidest
(repod, API kataloogid, rahastus), mitte tipust.

## 3. Riigid tippkihis

| Aasta | USA | Hiina | Muu | Meetod |
|---|---|---|---|---|
| 2023 | 61 | 15 | — | AI Index 2025, Epoch andmed |
| 2024 | 40 | 15 | Prantsusmaa 3, Euroopa kokku 3 | AI Index 2025 |
| 2025 | 59 | 35 | Lõuna-Korea 8, Euroopa 2 | AI Index 2026, varasem snapshot |
| 2025 | 66 | 36 | — | Epoch, loetud 2026-12-09 |

**Fakt:** Hiina notable mudelite arv enam kui kahekordistus 2024–2025
(15 pealt 35–36 peale, meetodist sõltuvalt), USA kasvas 40 pealt
59–66 peale. Euroopa jäi 2–3 mudeli juurde aastas kogu perioodil.

**Tõenäoline:** Riigi omistamine käib organisatsiooni asukoha järgi,
mitte autorite päritolu järgi. Diasporaa (vt süntees 1) tähendab, et
"USA mudel" on sageli mujal sündinud inimeste töö. Riigiarv mõõdab,
kus on arvutus ja palk, mitte kus on mõte sündinud.

## 4. Kihid 2–4: alusmudelid, repod, paberid

| Aasta | Epoch notable | Alusmudelid (AI Index) | HF uued repod | HF kokku aasta lõpus | arXiv kõik esitused | arXiv cs.CL |
|---|---|---|---|---|---|---|
| 2017 | 55 | — | — (Hub sündis 2019) | — | 123 523 | — |
| 2018 | 37 | — | — | — | 140 616 | 3 729 |
| 2019 | 68 | — | Hub algus | — | 155 866 | — |
| 2020 | 50 | — | — | — | 178 329 | 7 125 |
| 2021 | 79 | — | — | — | 181 630 | 8 083 |
| 2022 | 91 | umbes pool 2023 arvust | umbes 100 000 (hinnang) | 108 473 (30.12.2022 loendur) | 185 692 | 8 971 |
| 2023 | 119 | 149, neist umbes 66% avatud | 341 735 | 450 208 | 208 493 | 13 601 |
| 2024 | 99 | — | umbes 630 000 (hinnang) | 1 000 000 ületatud 25.09.2024 | 244 031 | 20 689 |
| 2025 | 111 | — | 1 184 880 | 2 264 880 | 284 486 | 23 753 |
| 2026 | 101 kuni 10.11 | — | umbes 747 000 esimese 7,7 kuuga; 3 268 687 kokku 24.11.2026 snapshot | üle 3 000 000 alates augustist 2026 | 347 747 kuni 28.11 (osaline) | 25 229 jaanuar–oktoober |

Meetodite märkused, ilma milleta tabel valetab:

- **HF repod:** avalikud mudeli-repod, iga fine-tune, merge, kvantiseerimine
  ja adapter loeb eraldi. 2025 lisandus 1 184 880 repot — rohkem kui
  kõigil varasematel aastatel kokku. Teine miljon tuli umbes 11 kuuga
  pärast esimest. Jaotus on äärmuslik: top 200 mudelit annavad umbes
  poole allalaadimistest, 85,6 protsendil mudelitest on alla 200
  allalaadimise kogu elu jooksul (2026 andmed). Qwen perekonnal üksi
  on üle 113 000 tuletise (HF kevad 2026 raport).
- **cs.CL:** kaks meetodit annavad eri arvu sama aasta kohta — 2025
  puhul 16 942 (esmane kategooria, arXiv kategooriastatistika) versus
  23 753 (API päring koos ristloetletutega). Tabelis on teine meetod,
  järjekindlalt 2020–2025. Kasv on mõlema meetodiga umbes kuuekordne
  2018–2025.
- **arXiv kõik:** arXiv enda kuustatistika summad kalendriaastati.
  AI-paberite osakaal (cs.LG, cs.CV, cs.CL, cs.AI, stat.ML vähemalt üks,
  iga paber üks kord): 11,9 protsenti 2017, 32,1 protsenti 2023,
  37,6 protsenti 2025.
- **Alusmudelid:** AI Index 2024 definitsioon 2023. aasta kohta; hilisemad
  AI Index väljaanded läksid üle Epoch notable definitsioonile, nii et
  seda rida ei saa otse edasi pikendada. See on definitsiooni vahetus,
  mitte langus.

## 5. Miks arvud omavahel ei klapi — ja miks see on leid, mitte viga

**Fakt:** AI Index 2025 ütles: 2024. aastal ligi 90 protsenti notable
mudelitest tööstusest, ülikoolidelt null, kokku 61 mudelit (tööstus 55).
Hiljem uuendatud Epoch andmed ütlevad 2024 kohta: kokku 99, tööstus 84
(84,8 protsenti), ülikoolid 3. Sama aasta, sama andmebaas, 61 versus 99 —
sest andmebaas kasvas tagantjärele 38 mudeli võrra.

**Fakt:** Sama muster 2025: AI Index 2026 snapshotis tööstus 93,
hilisemas lugemises 102; USA 59 versus 66; OpenAI 20 versus 22.

**Teooria:** Elav andmebaas kirjutab ajaloo pidevalt ümber ja iga
"rekordaasta" väide sõltub lugemiskuupäevast. Atlase reegel sellest
pakist edasi: iga loendus külmutatakse lugemiskuupäevaga ja uue
lugemise korral lisatakse uus rida, vana ei kustutata. Nii saab hiljem
näha ka seda, kuidas teadmine ise kasvas.

**Teooria:** Neli kihti liiguvad eri suundades korraga: tipp koondub
(vähem sektoreid, vähem riike, kolm firmat annavad suure osa),
põhi plahvatab (repod ja paberid kasvavad kiiremini kui kunagi varem).
Kes loendab ainult tippu, näeb oligopoli. Kes loendab ainult põhja,
näeb demokraatiat. Mõlemad on sama süsteemi kaks otsa: üks avatud
baasmudel sünnitab kümneid tuhandeid tuletisi.

## 6. Värske kontroll: uued huvitava omadusega mudelid

Kontrollitud 2026-12-14 uudised (13.–14. detsember):

- **Fakt:** Aleph Alpha Bienenelfe-Mini (13.12.2026): inglise-saksa MoE,
  11,9 miljardit parameetrit kokku, 0,65 miljardit aktiivset tokeni
  kohta, Apache 2.0, avatud checkpointid. Juba järjekorras (detsembri
  kaartide teema), uut rida ei vaja.
- **Fakt:** Cloudflare Clef 2 (13.12.2026): otsustusmudel (decision model)
  Qwen4 MoE baasil, Apache 2.0, ei genereeri teksti, tagastab
  tõenäosused ja vastab tüübitud küsimustele, kontekst 65 536 tokenit,
  kuni 32 pilti, hind 0,24 dollarit miljoni sisendtokeni kohta,
  väljund tasuta. Uus omadusklass: keelemudel, mis ei räägi, vaid otsustab.
  Lisatud järjekorda.
- **Fakt:** GPT-6.3 Astra oli 13.12 seisuga umbes 48 tundi üldiselt
  saadaval; juba pakis 10 kaetud perekonnana.

## Kuumad leiud

1. **Fakt:** Neli kihti, neli suurusjärku: 111 notable mudelit, 149
   alusmudelit (2023), 1 184 880 uut repot ja 23 753 cs.CL paberit
   (mõlemad 2025). Miks oluline: iga "mudelite arv" väide ilma kihita
   on tühi.
2. **Fakt:** Elav andmebaas kirjutab minevikku ümber: 2024 kokku oli
   AI Index 2025 snapshotis 61, hilisemas Epoch lugemises 99.
   Miks oluline: lugemiskuupäev on osa arvust.
3. **Fakt:** Koostöö ja ülikool kukkusid tippkihis 2023–2025
   (30 pluss 18 pealt 5 pluss 2 peale), aga osa on kirja panemise
   efekt ja kriteeriumide kallak tööstuse poole. Miks oluline:
   "ülikoolid kadusid" on liiga tugev väide nende andmete pealt.
4. **Fakt:** Hiina notable arv kahekordistus 2024–2025 (15 pealt
   35–36 peale), Euroopa jäi 2–3 juurde. Miks oluline: tipp on
   kahe riigi mäng, põhi on ülemaailmne.
5. **Teooria:** Tipp koondub ja põhi paljuneb sama mehhanismi tõttu:
   avatud baasmudelid (Qwen üle 113 000 tuletisega) muudavad ühe
   firma release'i kümnete tuhandete repode seemneks.

## Allikad

- Epoch andmed FactsFigs töötluses, loetud 2026-11-17:
  https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models
- Stanford AI Index 2025:
  https://hai.stanford.edu/ai-index/2025-ai-index-report
- Stanford AI Index 2026, peatükk 1:
  https://hai.stanford.edu/assets/files/ai_index_report_2026_chapter_1_research_development.pdf
- Epoch loendused, loetud 2026-12-09:
  https://aiadoption.org/ai-models-statistics/
  ja https://aiadoption.org/data/notable-ai-models-by-sector/
  ja https://aiadoption.org/data/notable-ai-models-by-organization-since-2014/
- Hugging Face kolme miljoni analüüs:
  https://huggingface.co/blog/ivanfioravanti/three-million-models-and-counting
- Hugging Face statistika, snapshot 2026-11-24:
  https://llm.co/graphics/hugging-face-statistics
- arXiv esitused aastati:
  https://publishingresearchconsortium.com/arxiv-submissions-per-year/
  ja https://www.summarizepaper.com/en/guides/arxiv-statistics/
- arXiv AI osakaal:
  https://parityai.pro/data/arxiv-ai-papers-share-2010-2026
- cs.CL aastati:
  https://presenc.ai/research/arxiv-ai-paper-volume-2020-2025
  ja https://mousse-project.org/nlp-trends-2026/
- Värsked release'id 13.12.2026:
  https://tpsreport.news/changelog
  ja https://theworldofai.org/ai-news/630a6358/

## Järjekorda lisatud sellest pakist

- Erinevate firmade arvu otsene loendus: Epoch CSV-st organisatsioonide
  unikaalne arv aastati, nimed ühendatud ja eraldi, üks külmutatud snapshot.
- Otsustusmudelid (decision models) oma klassina: Clef 2, aiXdecision-4B,
  Copiloti otsustusmudelid; keelemudel ilma teksti genereerimata.
