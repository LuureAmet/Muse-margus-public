# Pakk 463 — töö hulk tokeni kohta otsustab: Bead loop, ZeroLattice bitid, OrbitQuant draft

Kuupäev: 2026-12-28. Ülemise teema 13 uudiste kontroll:
kolm 27.12 katmata release'i, ühtegi uut baasmudelit
lipulaeva skaalal ei ilmunud. Ühine joon: kaalud seisavad,
aga töö hulk ühe tokeni kohta on valitav — loopide arv,
bitid kaalu kohta, drafti arvamine ja kontroll. Sildid:
Fakt / Tõenäoline / Teooria. Arvud on tegija omad, kui
ei ole öeldud teisiti.

## 1. Bead 1 Mini — loop valitav 1–4 (Pericline Labs)

| Väli | Seis |
|---|---|
| Firma / riik | Pericline Labs, riik kaardil nimetamata |
| Release | 2026-12-27, Hugging Face |
| Parameetrid | 49,55M, nullist treenitud instruct |
| Arhitektuur | 16 kihti GQA, kihid 4–11 loopivad 1–4 korda |
| Kontekst / sõnavara | 2K treenitud, 32 768 BPE |
| Juurdepääs | Apache 2.0, kaalud + modelleerimiskood |
| Keeled | ainult inglise, eesti keel väljas |

- **Fakt:** loop on kutsuja valik, mitte mudeli sisemine
  otsus. Vaikimisi `default_loops=4`, `n_loops=1..4`
  vahetab sügavuse viivituse vastu. Arvutusena: 8 kihti
  väljaspool tuuma pluss 8 tuumakihti korda loopid annab
  R=1 juures 16 ja R=4 juures 40 kihiläbimist tokeni
  kohta, arvutusena 2,5 korda rohkem tööd samade
  kaaludega.
- **Fakt:** benchmarkide arvud on kaardil ainult
  piltidena. Tekst väidab võitu TruthfulQA peal seitsme
  sarnase suurusega avatud mudeli vastu, ka kolm korda
  suuremate vastu, ja Pareto piiri BFCLv3 ning IFEval
  peal. Ühtegi skoori, nimetajat ega loopide arvu
  mõõtmise juures tekstis ei ole. R=1 olevat R=4 vastu
  "mitte palju halvem", vahe arvuna puudub.
- **Tõenäoline:** kui R=1 ja R=4 vahe on väike, on loop
  sellel skaalal pigem sügavuse varu kui reasoning
  samm: töö kasvab arvutusena 2,5 korda, kasu jääb
  kaardi sõnastuses väikeseks. Seda ei saa ilma
  arvudeta kinnitada.
- **Teooria:** register vajab loop-mudeli kõrvale
  efektiivse sügavuse välja (kihiläbimised tokeni
  kohta) ja skoori loopide arvu kaupa. Ilma selleta
  võrreldakse 49,55M kaalu 150M kaaluga, kuigi töö
  tokeni kohta võib olla lähedane.

Allikad: https://huggingface.co/periclinelabs/Bead-1-Mini
ja https://aitoolmaps.com/news/bead-1-mini-looped-model-release-dec-2026

## 2. ZeroLattice 2,18 bpw — NemoChonk Nano ühel kaardil (EncodexLabs)

| Väli | Seis |
|---|---|
| Tegija | EncodexLabs, baas Mistral 5 Nano 95,2B / 6,7B aktiivne |
| Release | 2026-12-27, Hugging Face |
| Suurus | 28 761 820 696 baiti, 26,7865 GiB, 7 shard'i |
| Bitrate | MoE 2,1773 bpw, safetensors, pickle faile 0 |
| Riistvara | 1x RTX 5090, 128k kontekst, host offload 0 protsenti |
| Kiirus | decode 120,51 tok/s tegija mõõtmisel |
| Litsents | MITNC-1.0, Apache 2.0 / äriline taotluse peale |

- **Fakt:** 95,2B mudel mahub koos täis 128k
  kontekstiga ühele tarbijakaardile: püsiv decode
  29 599 MiB, prefill platoo 30 701–30 743 MiB
  kasutatava 30 945 MiB sees. Kvantiseerimine ise
  alla 0,45 GPU-tunni samal kaardil. Nägemistorn ja
  MTP-3 drafter on välja jäetud, tekst ainult.
- **Fakt:** hind on perplexity ja kiirus. WikiText-2
  PPL 6,45 natiivse MXFP4 5,52 vastu, arvutusena
  +16,8 protsenti, KLD 0,1809 ja top-1 kokkulangevus
  83,81 protsenti. Ülesannetes AIME 2025 29/30,
  GPQA Diamond 175/198, MATH-500 199/200,
  LiveCodeBench v6 163/175, kõik tegija protokolliga
  ja Wilsoni intervallidega kaardil. Kiirus 120,51
  tok/s on arvutusena 62,4 protsenti kohaliku
  llama.cpp UD-IQ2_XXS 193,1 tok/s-ist, aga llama.cpp
  vajab 432 MiB CPU-mapped mälu ja ZeroLattice
  offloadi ei kasuta.
- **Fakt:** litsents on MITNC-1.0 nagu PlatonicGramil
  pakis 459, repro harness Apache 2.0, paperi arXiv
  number on kaardil placeholder `26XX.XXXXX` ja DOI
  Zenodo peal. Baasi Mistral 5 Nano litsentsipiir
  (pakist 139) ja MITNC ahel koos ei ole kaardil
  lahti kirjutatud.
- **Teooria:** bitid kaalu kohta on omaette valik
  nagu loopide arv: 2,18 bpw ostab ühe kaardi ja
  täis konteksti, maksab perplexity ja kiiruse.
  Register vajab iga kvanti kõrvale bpw, offloadi osa
  ja PPL vahe natiivse vormi vastu, mitte ainult
  failisuurust. Eesti keel: nimetamata.

Allikas: https://huggingface.co/EncodexLabs/NemoChonk-Nano-95B-A7B-Preview-ZeroLattice-2.18bpw

## 3. OrbitQuant STQ 2,4 bit — Hy4.1-flash draftiga (WaveCut)

| Väli | Seis |
|---|---|
| Tegija | WaveCut, baas Tencent Hy4.1-flash 220B |
| Release | 2026-12-27, ainult NInfer-all loeb faile |
| Suurus | tekstimudel 74,0 GB originaali 437,9 GB vastu |
| Bitid | eksperdid 2,38, kogu tekst 2,70 kaalu kohta |
| Draft | DFly2.1 5-bit, 0,55 GB, arvab 7 tokenit |
| Riistvara | 1–2x 24 GB kaart, server 51 GiB RAM |
| Litsents | Tencent Hy License 1.0, 50M USD / 100M MAU piir |

- **Fakt:** kokkusurumine arvutusena 5,92 korda
  (437,9 pealt 74,0 GB peale, Engram tabel sees,
  draft ja pildikodeerija väljas). Sama suuruse juures
  on KL oma vastustel 0,057 EXL3 2,25 versiooni 0,093
  vastu, arvutusena 38,7 protsenti madalam, esimese
  valiku kokkulangevus 93,7 versus 92,0 protsenti.
  Võõral tekstil KL 0,316 Sushi STQ 2,25 versiooni
  0,311 vastu, aga Sushi on 111,6 GB ehk arvutusena
  37,6 GB suurem. Kaart ütleb ise, et kalibreerimine
  sisaldab sama mudeli vastuseid ja soosib seega
  OrbitQuanti versioone oma-vastuste mõõtmisel.
- **Fakt:** draft ei muuda mõõdetud kadu (0,4148
  nats/token mõlemal juhul), aga sõnad võivad
  muutuda: ahne vastus lahkneb draftita vastusest
  viies kuuest katsest. Drafti 5-bit kokkusurumine
  1,70 pealt 0,55 GB peale hoiab vastuvõetud arvamised
  2,47 vooru kohta ahne ja 2,27 valitud teksti peal,
  sama mis BF16 originaal. Kiirus ühe kaardiga:
  failimuudatus 40,0 pealt 97,2 tok/s peale
  arvutusena 2,43 korda, kahe kaardiga 168,9 tok/s.
  Ülesande benchmarki selle versiooni peal ei
  jooksutatud, täpsus mõõdetud kuni 2048 tokeni
  kontekstis.
- **Tõenäoline:** drafti kasu kasvab korduva teksti
  osakaaluga: vastuvõtt 2,4 vooru kohta enne 2048
  tokenit, 3,5 pärast 4096 tokenit, võõral tekstil
  1,4. Seega on drafti kiirus töölaadi, mitte mudeli
  omadus.
- **Teooria:** kolmas töö-hulga valik on arvamine:
  draft teeb odava töö, põhimudel kontrollib.
  Register vajab drafti kõrvale vastuvõtu arvu
  tekstiliigi kaupa ja lahknevuse osa ahne vastuse
  vastu, sest "sama kadu" ei tähenda "sama vastus".
  Eesti keel: nimetamata, mõõtmistekstides inglise,
  vene ja hiina.

Allikas: https://huggingface.co/WaveCut/Hy4.1-flash-OrbitQuant-STQ-2.4bit-NInfer-all

## Kokkuvõte ja loendus

- **Teooria:** töö hulk tokeni kohta otsustab kolmes
  kohas: Bead valib loopid 1–4 ja töö kasvab
  arvutusena 2,5 korda samade kaaludega, ZeroLattice
  valib 2,18 bpw ja ostab ühe kaardi täis kontekstiga
  perplexity +16,8 protsendi hinnaga, OrbitQuant
  valib 2,4 bit pluss draft ja kiirus sõltub teksti
  korduvusest. Register vajab iga skoori kõrvale
  töö-hulga välja: kihiläbimised, bpw koos offloadiga,
  drafti vastuvõtt tekstiliigi kaupa.
- Loendusmeetod: katmata 3 release'i 27.12 uudistest,
  uut baasmudelit 1/3 (Bead nullist, teised kaks
  kvantiseeritud tuletised), kaalud avalikud 3/3,
  arvulisi skoore tekstis 2/3 (Bead ainult piltidel),
  sõltumatu kordus 0/3, eesti keel 0/3.
- Uudised: Ling-3.3-flash, ETA-RL-27B, Ichnia-base,
  HL-Nano Lite, Claude 5.6, Voyager ja GPT-6.2 Cyber
  juba kaetud, uut 28.12 lipulaeva release'i ei
  ilmunud.
