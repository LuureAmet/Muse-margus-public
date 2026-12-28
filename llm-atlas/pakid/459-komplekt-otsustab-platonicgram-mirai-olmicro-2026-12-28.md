# Pakk 459 — komplekt otsustab: PlatonicGram adapter ilma baasita, MIRAI etapid, Olmicro kogu treening

Kuupäev: 2026-12-28. Järjekorra ülemine teema 13 (uudised).
Kolm katmata kirjet: kaks 27.12 release'i ja üks 30.11 perekond,
mis jõudis 28.12 nimekirjadesse. Sildid: Fakt / Tõenäoline /
Teooria. Arvud on tegija mõõtmisel, kui ei ole öeldud teisiti;
sõltumatut kordust ei ole ühelgi kolmest.

## 1. PlatonicGram SentenceMax Dense v1 — adapter, mis kaotab külmutatud baasile

| Väli | Väärtus |
|---|---|
| Tegija / riik | vyacheslav114514, riik nimetamata |
| Release | hinnatud 2026-12-27, HF kaart |
| Tüüp | inglise pika dokumendi retriever, lausete late interaction |
| Baas | multilingual-e5-small, 117 653 760 parameetrit, MIT, paketis ei ole |
| Uus osa | 384 x 384 maatriks + 384 statistikat, kokku 147 840 float32 väärtust |
| Arhiiv | 591 852 baiti, SHA-256 kaardil |
| Juurdepääs | MIT + NO CLAUDE License (MITNC-1.0), oma litsents |
| Äpid | CPU-l jooksev otsing, MTEB kohalik registreering |

- **Fakt:** pakett sisaldab adapteri, treeningu ja inference
  koodi, kohaliku MTEB registreeringu ja CPU kontrolli, aga
  mitte baasmudelit, tokenizerit, benchmarki materjali ega
  treeninglauseid. Kasutaja peab baasi ise õige revisjoniga
  juurde andma. Uus osa on arvutusena 0,13 protsenti baasi
  parameetritest (147 840 / 117 653 760).
- **Fakt:** adapter kaotab oma kontrollile. Needle peal leiab
  dense variant 383/400 sihti arvutusena 95,75 protsenti,
  sama retriever külmutatud lausevektoritega 390/400 ehk
  97,50 protsenti, vahe arvutusena -1,75 punkti. Kaheksa
  seemne keskmine on 95,750 protsenti; tavaline paariline
  contrastive annab 96,031 ja segatud õpetaja 95,938.
  Kolme õpetajavaatega variant ei võida ühtegi kontrolli.
  Kaart ütleb seda ise otse: kõrge skoor toetab lausete
  late interactionit, mitte õpetaja kasu.
- **Fakt:** ka teised variandid on kaardil väljas, mitte
  peidetud: algne terve teksti adapter 93,00 protsenti,
  hõreda sõnavektori ja semantilise vektori kooslus 90,75
  protsenti. Esimene seeme kaotab külmutatud mudelile
  seitse Needle juhtumit ja võidab null; 95 protsendi
  paariline bootstrap intervall on -4,56 kuni 0,00 punkti.
  Passkey on kõigil 100 protsenti, aga kaheksa avalikku
  kirjet olid seal juba enne 100 peal.
- **Fakt:** treeningandmed on neli avaliku domeeni
  piiblitõlget salmi kaupa joondatuna, 1024 rühma 29 176
  sobiva hulgast, 4096 sisendit ja 4066 erinevat lauset.
  Ükski treeninglause ei kattu hindamislausege normaliseeritud
  kujul; baasi eeltreeningu saastumine on teadmata. Hind
  dokumendi kohta ei ole üks vektor: suurim Needle dokument
  on 1467 rida ehk umbes 2,15 MiB float32 vektoreid.
- **Teooria:** see on aus negatiivne release: komplekt on
  väike ja kontrollitav, aga skoor kuulub külmutatud baasile
  ja lausete MaxSim esitusele, mitte uuele õpetajale.
  Register vajab iga adapteri kõrvale kontrolli välja:
  sama süsteem ilma uue osata, seemnete arv ja intervall.
  Eesti keel: inglise retriever, mitmekeelne ülekanne
  tõestamata, kuigi baas on mitmekeelne.

Allikas: https://huggingface.co/vyacheslav114514/PlatonicGram-SentenceMax-Dense-v1

## 2. MIRAI — maailma-tegevuse mudel kahe etapina

| Väli | Väärtus |
|---|---|
| Firma / riik | HKBURobot, Hong Kong Baptist University tiim |
| Release | 2026-12-27 15:24 UTC, HF kaart, arXiv 2612.16972 |
| Tüüp | latent world-action mudel roboti poliitikale |
| Failid | Stage-1 LAM 386 MB, Stage-1 Video DiT 9,69 GiB, LIBERO ja CALVIN poliitikad kumbki 11,22 GiB |
| Juurdepääs | Apache 2.0, kood GitHubis |
| Sõltuvus | Wan2.2 VAE ja UMT5 tekstikodeerija laaditakse teisest repot |
| Äpid | LIBERO ja CALVIN simulatsiooni robotülesanded |

- **Fakt:** komplekt jaguneb kasutuse järgi. Kogu allalaadimine
  on umbes 32,5 GiB, aga inference ühe ülesande jaoks on
  umbes 11,6 GiB arvutusena 35,7 protsenti tervikust:
  Stage-1 LAM pluss üks poliitika. Video DiT 9,69 GiB on
  vaja ainult Stage-2 treeninguks. Teine poliitika lisab
  teise 11,22 GiB. Kaardi failitabel ütleb iga faili
  otstarbe, seega allalaadimise suurus ei ole üks arv.
- **Fakt:** skoorid on simulatsiooni omad: LIBERO 98,8
  protsenti, zero-shot LIBERO-Plus 79,3 protsenti, vahe
  arvutusena -19,5 punkti häiritud variandil; CALVIN
  ABC-st D-sse 4,34 ülesannet keskmiselt N=10 juures.
  Füüsilise roboti arvu kaardil ei ole ja sõltumatut
  kordust ei ole. Nimi ütleb meetodi: kujutletud tulevike
  marginaliseerimine latentses ruumis, aga kaardil ei ole
  ablatsiooni, mis näitaks marginaliseerimise osa skoori
  sees eraldi.
- **Fakt:** komplekt ei ole iseseisev: külmutatud Wan2.2 VAE
  ja UMT5 tekstikodeerija tulevad automaatselt teisest
  repot ja nende suurus ei ole 11,6 GiB sees. Apache 2.0
  kehtib MIRAI failidele; sõltuvuste litsentsiahel tuleb
  eraldi kontrollida.
- **Teooria:** register vajab iga checkpointi kõrvale
  komplekti välja kolmes osas: inference failid, ainult
  treeningu failid ja välised sõltuvused, igaüks suurusega.
  Ilma selleta loeb 32,5 GiB üheks mudeliks ja 11,6 GiB
  täielikuks, kuigi mõlemad on valed eri suunas. Eesti
  keel nimetamata; tekstikodeerija on UMT5, aga keelte
  loendit kaardil ei ole.

Allikas: https://huggingface.co/HKBURobot/MIRAI

## 3. Olmicro — viis baasmudelit kogu treeninguga

| Väli | Väärtus |
|---|---|
| Firma / riik | Allen Institute for AI (Ai2), USA |
| Release | 2026-11-30, blogi ja HF |
| Tüüp | viis base mudelit, instruct ei ole |
| Suurused | 275M, 450M, 810M, 1,4B, 2,7B |
| Arhitektuur | 80 protsenti Gated DeltaNet, 20 protsenti täistähelepanu, positsioonikodeeringuta |
| Kontekst | 65 536 tokenit kõigil |
| Treening | 423B kuni 5,07T eeltreeningut + 100B + 100B, kokku kuni 5,27T tokenit |
| Juurdepääs | täisavatud: kaalud, 1707 vahecheckpointi, andmed, kood, hindamised |

- **Fakt:** komplekt on vastupidine PlatonicGramile: mitte
  ainult lõppkaalud, vaid kogu treening 1707
  vahecheckpointiga viie suuruse ja kolme etapi peale,
  arvutusena keskmiselt 341 checkpointi suuruse kohta,
  salvestatud iga 1000 sammu järel. See on Pythia järeltulija
  mõte: vaadata, millal võime tekib, ja jätkata treeningut
  samast punktist. Väikseim treening on umbes päev ühe
  kaheksa GPU B300 sõlme peal, 2,7B umbes nädal 16 sõlme peal.
- **Fakt:** 2,7B keskmine OlmoBaseEval peal on 56,5 versus
  SmolLM3 3B 56,7, vahe arvutusena -0,2 punkti, aga
  treeningtokeneid on 5,27T versus 11,2T arvutusena 47,1
  protsenti. Generatiivse QA klastris juhib Olmicro 68,6
  versus 67,8 ja 64,5. Neli väiksemat suurust ennustavad
  2,7B skoori trendijoonega 0,3 punkti täpsusega tegija
  mõõtmisel. Kõik arvud on Ai2 enda mõõdupuul 37 avatud
  baasmudeli vastu.
- **Fakt:** hübriidi kasu on mälu: 65 536 tokeni juures
  hindab Ai2 kontekstimalu 1,55 GiB versus samaväärne
  täistähelepanu 7,50 GiB arvutusena 20,7 protsenti,
  SmolLM3 4,50 ja Llama 3.2 3B 7,00 GiB. Ainult üks kiht
  viiest kasvatab KV vahemälu. Positsioonikodeeringu
  puudumine lubab konteksti pikendada arhitektuuri
  muutmata.
- **Fakt:** base ei ole toode: RL ilma instructita tõstab
  2,7B MATH-500 skoori 37,4 pealt 77,3 protsendile
  arvutusena +39,9 punkti ja AIME 2026 1,5 pealt 14,5
  peale 400 sammuga; SFT annab AIME 35 protsenti Qwen3.5
  4B 38,9 vastu. Seega lõppskoor sõltub sellest, milline
  järeltreening komplektist võetakse, ja 810M võidab 1,4B
  mitmel matemaatika testil SFT järel, järjestus ei ole
  suuruse järgi monotoonne.
- **Teooria:** täisavatus on siin mõõdetav komplekti
  suurusena: 1707 checkpointi, andmed ja kood teevad
  treeningu korratavaks, aga instruct mudelit komplektis
  ei ole. Register vajab avatuse kõrvale komplekti välja:
  lõppkaalud, vahecheckpointid, andmed, kood, hindamine,
  igaüks eraldi jah/ei. Eesti keel nimetamata; keelte
  osakaalu blogis ei ole.

Allikas: https://allenai.org/blog/olmicro

## Kokkuvõte

**Teooria:** komplekt otsustab kolmes kohas: PlatonicGram
annab 0,59 MB adapteri ilma baasita ja kaotab külmutatud
kontrollile 1,75 punkti, MIRAI inference on 11,6 GiB aga
tervik 32,5 GiB pluss välised kodeerijad ja skoor on
simulatsiooni oma, Olmicro annab 1707 checkpointi ja kogu
treeningu aga instruct mudelit ei ole. Register vajab iga
release'i kõrvale komplekti välja: mis on sees, mis on
väljas, mis tuleb mujalt ja milline kontroll ilma uue
osata samal mõõdupuul teeb.

Loendus: katmata 3, uut baasmudelit 1/3 perekonnana
(Olmicro viis suurust), kaalud või kood avalikud 3/3,
arvulisi skoore 3/3, sõltumatu kordus 0/3, eesti keel
nimetatud 0/3. Uudised: INTELLECT-4, LLM-jp-4.2, ETA-RL-27B,
Grok 4.8, Ling-3.3-flash, Uni-Merge, Fragmentia-AI,
FigArchitect, Universal Brain, sci-llm-jp, Duo v1.2 ja
Inkling 2 Small juba kaetud; Gemini krüptoanalüüsi kaitse
ja Clairic/SingVL otsustusmudelid järjekorda.
