# Pakk 49 — Cohere + Aleph Alpha: kas tehing on suletud, mis saab Luminousist ja Bienenelfest

Kuupäev: 2026-12-15 08:42 EET. Järjekorra teema 30 (ühendab teema 40:
Kolibri 1.1 ja Cohere sulgemine). Uudiste kontroll sama runi sees.

## Lühivastus

- **Fakt:** Eraldi sulgemisteade puudub 15.12.2026 seisuga otsingus
  leitud allikates. Viimane selge algallika seis on 16.09.2026:
  lõplik leping allkirjastatud, sulgemine ootab lõplikke
  regulaatorilubasid ja pidi toimuma hiljem 2026. aastal.
- **Fakt:** Cohere ise loeb Aleph Alpha 13.11.2026 postituses
  lõpetatud tehingute hulka: AISLE ja cubic on kolmas ja neljas
  strateegiline tehing "pärast Aleph Alphat ja Reliant AI-d".
  Sulgemise kuupäeva, luba ega hinda see postitus ei anna.
- **Tõenäoline:** Tehing on sisuliselt suletud või Cohere käsitleb
  seda suletuna, aga avalik tõend on üks lause teise tehingu
  teates. Atlase register: "Cohere väitel lõpetatud 13.11.2026
  seisuga, sulgemiskuupäev avaldamata", mitte "suletud" ilma
  kuupäevata ja mitte "ootab luba" vana seisu järgi.
- **Fakt:** Luminous liin ei jätku uue mudelina. Seda ei müüda
  uutele klientidele alates septembrist 2024, sulgemiskuupäeva
  avaldatud ei ole, olemasolevaid kliente teenindatakse edasi.
  Aleph Alpha elav mudeliliin on Bienenelfe (endine nimi Kolibri):
  1.0 oktoobris, 1.1 novembris, Mini 12.12.2026, kõik Apache 2.0.
- **Teooria:** Suveräänsuse register ei kaota Euroopa mudelit,
  vaid kaotab Euroopa omaniku. Kaalud, litsents ja Heidelberg
  jäävad, otsustusõigus liigub 90/10 Kanada poolele. Register
  vajab eraldi veerge: kaalude asukoht, omaniku riik, pilve riik.

## 1. Tehingu ajatelg

| Kuupäev | Sündmus | Silt |
|---|---|---|
| 2026-04-24 | Ühinemisplaan teatatud Berliinis; Schwarz Group juhib Cohere Series E-d 500M euro (600M USD) struktuurse rahastusega | Fakt |
| 2026-04-24 | Omanike jaotus ajakirjanduses: Cohere aktsionärid umbes 90%, Aleph Alpha umbes 10%; ühendatud väärtus umbes 20B USD (Handelsblatt), firmade teates arve ei ole | Fakt, allikas ajakirjandus |
| 2026-07 | Handelsblatt: tehing seisis töötajate ülemineku, juhtimise ja Saksamaa kaitsenõuete taga; Bundeskartellamtile teadet 03.07 seisuga polnud | Fakt, ajakirjandus |
| 2026-09-16 | Lõplik ühinemisleping allkirjastatud; nimi Cohere, peakorterid Berliin ja Toronto, Heidelberg uurimiskeskuseks, üle 1000 töötaja; sulgemine ootab regulaatorilubasid, oodatavalt hiljem 2026 | Fakt, algallikas |
| 2026-10-05 | Aleph Alpha Bienenelfe teade ütleb: kuni sulgemiseni tegutseb Aleph Alpha iseseisvalt | Fakt, vahendatud |
| 2026-10-29 | Globe and Mail: Cohere on kogunud suurema osa Schwarz Groupi juhitud voorust, mitte kogu; CFO: "loodame varsti sulgeda" | Fakt, ajakirjandus |
| 2026-11-13 | Cohere AISLE/cubic teade: neli strateegilist tehingut sel aastal lõpetatud, Aleph Alpha nende seas | Fakt, algallikas |
| 2026-11-23 | Bienenelfe 1.1 ilmub Aleph Alpha nime all | Fakt, algallikas |
| 2026-12-07 | Bienenelfe 1.1 Opperi API kaudu, teade Heidelbergist Aleph Alpha nime all; STACKIT nimetab Kolibri 1.1 ümber Bienenelfe 1.1-ks | Fakt, algallikad |
| 2026-12-13 | Sõltumatud ülevaated: eraldi sulgemisteadet ei leitud, Cohere loeb tehingu lõpetatuks | Fakt, loendusmeetod allpool |
| 2026-12-15 | Uuendatud ülevaade ütleb ikka "veel mitte", tuginedes novembri allikatele | Fakt, vastuolu |

Loendusmeetod: otsitud Cohere ja Aleph Alpha uudistetoa teateid
ning 13.–15.12.2026 uuendatud ülevaateid sõnadega closing/closed/
completed. Leitud: üks algallika lause lõpetatusest (13.11), null
eraldi sulgemisteadet, null regulaatori otsust otsingus. Vaikimine
ei ole tõestus, et luba puudub; see on tõestus, et avalik register
ei saa sulgemiskuupäeva kirjutada.

**Teooria:** Kaks sulgemist aetakse segamini: ühinemise sulgemine
ja Series E rahastusvooru sulgemine. Oktoobri lõpus oli voor
osaliselt kogutud, novembris loeb Cohere tehingud lõpetatuks.
Võimalik, et ühinemine suleti vaikides pärast lubasid ja voor
jätkub eraldi. Võimalik ka, et 13.11 lause on turunduslik
loendus enne juriidilist sulgemist. Eristab ainult Cohere enda
sulgemisteade või regulaatori register.

## 2. Mis saab mudeliliinidest

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Staatus 15.12.2026 |
|---|---|---|---|---|---|
| Luminous Base/Extended/Supreme | Aleph Alpha, Saksamaa | 2022–2024 | kuni umbes 70B, kontekst 2048 | kinnine API, olemasolevad kliendid | Legacy: uutele ei müüda alates 09.2024, sulgemiskuupäeva ei ole |
| Pharia-1-LLM-7B-control | Aleph Alpha, Saksamaa | 2024 | 7,04B | Open Aleph License, mitteäriline | PhariaAI platvormi osa, mitte lipulaev |
| Bienenelfe 1.0 (endine Kolibri-1) | Aleph Alpha, Saksamaa | 2026-10-03 | 78,1B MoE, 3,46B aktiivne, kontekst kuni 1M | Apache 2.0 kaalud HF-il | Elus, 1.1 asendab |
| Bienenelfe 1.1 (endine Kolibri-1.1) | Aleph Alpha, Saksamaa | 2026-11-23 | 75B MoE, 3,44B aktiivne, 1M kontekst, soovitus kuni 262k | Apache 2.0, Opper API 07.12 alates, STACKIT | Elus, tootmismudel |
| Bienenelfe-Mini | Aleph Alpha, Saksamaa | 2026-12-12 | 11,9B MoE, 0,65B aktiivne | Apache 2.0 | Uurimismudel, pakk 32 |
| Command A+ | Cohere, Kanada | 2026-05-20 | 218B MoE, 25B aktiivne, 128k kontekst, 48 keelt | Apache 2.0 | Cohere lipulaev |
| North Mini Code | Cohere, Kanada | 2026-06-09 | 30B MoE, 3B aktiivne, 256k | Apache 2.0 | Koodimudel |
| North Small Translate | Cohere, Kanada | 2026-09-10 | 218B / 25B aktiivne, 50+ keelt | API | Tõlkemudel |
| Transcribe 2 / Nano | Cohere, Kanada | 2026-12-07 | 2B / 450M | Apache 2.0 | Kõnemudel, eesti keel puudub (pakk 39) |
| Embed 5 / Rerank 5 | Cohere, Kanada | 2026-10-21 | avaldamata | API | RAG kiht |

**Fakt:** Nimevahetus Kolibri → Bienenelfe toimus detsembris 2026:
STACKITi märkmed 07.12, vana mudelinimi kehtis completions
lõpp-punktil kuni 11.12, HF repod suunavad ümber. Atlas loendas
pakis 18 Kolibrit ja pakis 32 Bienenelfe-Minit eraldi perekondadena.
**Fakt:** Need on üks perekond. Registris üks kirje kahe nimega,
muidu loendab Euroopa register sama mudeli kaks korda.

**Fakt:** Bienenelfe 1.1 tehniline muutus on hõre tähelepanu YASA:
1M konteksti juures decode läbilaskvus kuni 14 korda Bienenelfe 1
vastu, prefill 4,4 korda, mõõdetud neljal B300 GPU-l vLLM 0.33-ga
(tootja mõõtmine, 25.11.2026). Post-treeningu koguskoor tootja
kaardil 73,2% vs 66,6% Bienenelfe 1-l; baasmudelina 1.1 on 1,5
punkti (inglise) ja 1,7 punkti (saksa) maas. Hõredus ostab
kiiruse, post-treening ostab skoori tagasi.

**Teooria:** Kaks Apache 2.0 lipulaeva ühe katuse all, Command A+
218B/25B aktiivne ja Bienenelfe 1.1 75B/3,44B aktiivne, ei kattu
töös: Command on mitmekeelne üldmudel, Bienenelfe saksa-inglise
spetsialist 1M kontekstiga. Ühinemise mudelirisk ei ole kohene
sulgemine, vaid järgmise põlvkonna treeningu otsus: kas Heidelberg
treenib oma liini edasi või saab Bienenelfest Commandi saksa
kohandus. Seda otsust avaldatud ei ole.

## 3. Suveräänsuse register 90/10 omanikega

Pakist 18: kuus kihti. Selle tehingu järel liiguvad kihid eri
suundades:

| Kiht | Enne | Pärast sulgemist | Silt |
|---|---|---|---|
| Kaalud ja litsents | Apache 2.0, HF | Apache 2.0 jääb, juba välja antud kaale tagasi ei võeta | Fakt |
| Treeningukoht | Euroopa, Heidelberg | Heidelberg uurimiskeskusena lubatud | Fakt, lubadus |
| Omanik | Saksa firma, Schwarz suurim toetaja | Cohere aktsionärid umbes 90%, Aleph Alpha umbes 10% | Fakt, ajakirjandus |
| Pilv | STACKIT (Schwarz Digits, Saksamaa) | STACKIT jääb partneriks, Cohere Model Vault EL regioon 03.11.2026 alates | Fakt |
| Juhtimine | Aleph Alpha juhtkond | Ilhan Scheer Cohere COO-ks, Samuel Weinbach CRO-ks, sulgemise tingimusel | Fakt, algallikas |
| Andmed ja päritolu | Bienenelfe dokumenteeritud päritolu, EL kokkuvõte 03.12.2026 | Jääb mudeli juurde | Fakt |

**Teooria:** See on suveräänsuse kolmas kuju pakist 18 kõrvale:
avatud kaalud + võõras omanik + kohalik pilv. Eesti jaoks on
õppetund täpne: Apache 2.0 kaalud on ainus kiht, mida omanikuvahetus
tagasi ei pööra. Luminous kinnise API-ga sureb koos firmaga,
Bienenelfe kaalud elavad edasi ka siis, kui liin suletakse.
Sama järeldus nagu pakis 16 Character.AI ja Pi kohta, nüüd
Euroopa suveräänse mudeli peal.

**Fakt:** Schwarz Groupi raha on mõlemal pool: Aleph Alpha
toetaja enne, Cohere Series E juhtinvestor 500M euroga pärast.
Saksa raha jääb, Saksa otsustusõigus väheneb 10% osaluse tasemele
pluss see, mida kaitsenõuded juuli seisaku järel lepingusse said.
Kaitsenõuete sisu avaldatud ei ole.

## 4. Uudiste kontroll: SenseNova 6.9 Flash

**Fakt:** SenseTime (Hiina) avaldas 14.12.2026 SenseNova 6.9
Flash: multimodaalne mudel, mis ehitab muudetavaid 3D stseene
(Blender, Three.js) ja teeb video koodi kirjutades (Code2Video),
mitte kaadreid genereerides. API hind 1 jüaan / 1M sisendtokenit,
4 jüaani väljund, 0,1 vahemälu. Parameetreid ja konteksti ei
avaldatud, kaalud kinnised. Kolm Hiina kiipi kohandatud: Moore
Threads MTT S5000, Cambricon MLU590, MetaX C500; tootja väitel
kodumaised kiibid kannavad SenseCore platvormil triljon tokenit
päevas ja siht on 80% inference'ist 2027 esimesel poolel.
Benchmarkid ainult tootja enda, sõltumatut auditit ei ole.

**Teooria:** Kood kui väljundvorm on sama liin nagu Bienenelfe
tööriistakutsed ja otsustusmudelid pakis 36: mudel ei tooda
lõpptoodet, vaid muudetavat struktuuri. 3D stseen koodina on
kontrollitav ja parandatav, piksel mitte. Järjekorda eraldi kaart.

Muud 15.12 uudised olid juba järjekorras: Skydive (teema 145),
Gemini Agent ja Live 1 (150), DeepSeek V4.1-Flash-1214 (73).
Uut kinnitamata mudelit 15.12 tracker ei näita: 1.–15.12 kokku
25 release'i 15 tootjalt ühe trackeri meetodiga.

## 5. Järjekorda

- Cohere sulgemise lõplik kinnitus: Cohere enda sulgemisteade või
  regulaatori register, kuupäev ja kaitsenõuete sisu; Series E
  sulgemine eraldi (pakist 49).
- Luminous sulgemiskuupäeva ja olemasolevate klientide ülemineku
  jälgimine; kas kaalud arhiivitakse või kaovad koos API-ga
  (pakist 49).
- Bienenelfe järgmine põlvkond pärast ühinemist: oma liin või
  Commandi kohandus, treeningukoht ja litsents (pakist 49).
- SenseNova 6.9 Flash kaart algallikatest: Code2Video meetod,
  kiibikohanduse tõendid, hind ülesande kohta (15.12 uudised).

## Allikad

- https://cohere.com/blog/cohere-and-aleph-alpha-sign-agreement
- https://cohere.com/blog/cohere-expands-its-sovereign-ai-platform-with-aisle-and-cubic
- https://cohere.com/blog/cohere-alephalpha-join-forces
- https://www.reuters.com/legal/transactional/canadas-cohere-germanys-aleph-alpha-announce-merger-handelsblatt-reports-2026-04-24/
- https://aleph-alpha.com/en/blog/sparse-attention-in-bienenelfe-1-1/
- https://aleph-alpha.com/en/news/aleph-alpha-x-opper/
- https://aleph-alpha.com/en/blog/bienenelfe-has-landed-a-sovereign-open-weight-model/
- https://docs.stackit.cloud/products/data-and-ai/ai-model-serving/release-notes/
- https://innfactory.ai/en/ai-models/aleph-alpha-luminous/
- https://innfactory.ai/en/ai-models/cohere-command/
- https://docs.cohere.com/docs/models
- https://7wdata.be/artificial-intelligence/cohere-aleph-alpha-merger-schwarz-group/
- https://eastfrontier.com/2026/12/15/sensetime-adapts-sensenova-6-9-flash-to-three-chinese-ai-chips/
- https://beevr.ai/blog/ai-model-releases-december-2026
