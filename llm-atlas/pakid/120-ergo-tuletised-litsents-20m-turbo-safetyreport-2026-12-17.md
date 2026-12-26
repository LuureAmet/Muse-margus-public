# Pakk 120 — Ergo tuletised ja litsentsi praktika: 20M USD piir, Turbo hind, Safety Report, teadmiste piir

Valmis 2026-12-17 13:57 EET. Järjekorra teema 100 (pakist 32).
Meetod: veebiotsing 17.12.2026, algallikad (HF mudelikaart, litsents)
ja teisejärgulised loendused kuupäevaga. Tuletiste loendus on
otsingupõhine alampiir, mitte HF API täisloendus — HF API loendus
jääb järjekorda. Lekkinud kaalude linke ei ole, siin on ainult
avalikud release'id.

## 1. Mudeli kaart lühidalt (kordus pakist 32, ainult auditiks vajalik)

| Väli | Väärtus |
|---|---|
| Nimi | Amazon Ergo 1.0 |
| Firma / riik | Amazon Frontier Model Research (FMR), USA; EL-is pakkuja Amazon Media EU S.à r.l. |
| Release | 2026-12-01, re:Invent |
| Parameetrid | 1,1T kokku / 55B aktiivne (5,0%), 256 marsruuditud eksperti, 8 aktiivset + 1 jagatud |
| Kontekst | 1 048 576 tokenit sisse, 131 072 välja, ainult tekst |
| Kaalud | MXFP4 626 GB, MXFP8 1,17 TB, BF16 2,22 TB, lisaks Ergo-dspark draft 6,48 GB |
| Juurdepääs | kaalud HF-il, Bedrock 1/3 USD per 1M tokenit (sisend/väljund), vahemälu 0,03 |
| Litsents | Amazon Ergo Open-Weights License (oma, mitte Apache/MIT) |
| Äpid | Bedrock, Kiro, OpenRouter, Ollama cloud, koodiagendid |

## 2. Litsentsi 20M piir praktikas

- **Fakt:** Litsents on tasuta ja lubab kasutada, kopeerida,
  fine-tune'ida, muuta, levitada, sublitsentsida ja müüa, ka
  ärilistes toodetes. Tingimused: litsents liigub koopiaga kaasa,
  kehtib Acceptable Use Policy (Exhibit A), treeningandmete
  taastamine on keelatud.
- **Fakt:** 20M USD piir käib ainult model-as-a-service äri kohta:
  kui litsentsisaaja ja sidusettevõtete kogukäive ületab 20M USD
  mistahes 12 kuu jooksul JA ta pakub Ergot kolmandatele API või
  hostitud endpointina, peab enne pakkumist Amazoniga eraldi
  kirjaliku lepingu sõlmima. Sisekasutus, teadus ja oma toote
  funktsioon, mis ei ole MaaS äri, on piirist väljas.
- **Fakt:** Piir ei peatanud hostijaid: 01.–02.12 ilmus Ergo
  OpenRouteris kuue välispakkuja juures (Inference.net, Reka,
  io.net, Featherless, Morph, Pareto Inference). 15.12 loendus:
  17 endpointi 14 pakkuja juures, sisend 0,75–2,00 USD per 1M.
  17.12 kataloogiloendus: 10 serveerimiskohta, odavaim sisend
  0,6375 ja väljund 1,9875 USD (Chutes), Bedrock global 1/3,
  Bedrock US 1,10/3,30. Loendusmeetod erineb (endpoint vs pakkuja
  vs koht), seega arvud ei ole otse võrreldavad; suund on kasv.
  Hinna laius samal päeval arvutusena 1,10/0,6375 = 1,73x sisendil.
- **Tõenäoline:** Ükski avalik allikas ei nimeta pakkujat, kes oleks
  20M lepingu sõlminud või keda oleks keelatud. Piir toimib
  läbirääkimise väravana suurtele hostijatele, mitte keeluna:
  väike hostija serveerib vabalt, suur peab Amazoni uksele koputama.
  Võrdlus pakist 119: Jamba Large litsentsi piir on 50M USD ja
  laiem; Ergo piir on madalam, aga kitsam (ainult MaaS).
- **Fakt:** Amazoni enda launch-postitus ja HF kaardi lühikirjeldus
  20M piiri ei maininud; AWS tootelehe FAQ lisati pärast 02.12
  õhtut. Piir oli litsentsi tekstis algusest peale, turunduses mitte.

## 3. Tuletised: abliteration esimesel päeval, üks tagasivõtmine

- **Fakt:** Keeldumisvabad tuletised ilmusid release'i päeval
  01.12.2026. 04.12 inventuur loendas 4 perekonda: OpenUncensored
  (MXFP4 626 GB, avalik, ka API kaudu), mrfakename (MXFP4 + GGUF,
  avalik), Lyber AI (BF16/MXFP4, gated käsitsi kinnitusega),
  OrcaRouter (GGUF, tagasi võetud umbes 2 tundi pärast postitamist).
  Loendusmeetod: HF nähtavad repod inventuuri kuupäeval, alampiir.
- **Fakt:** OpenUncensoredi meetod: keeldumissuund 128 kahjuliku ja
  128 kahjutu prompti residuaalvoost, muudetud ainult attentioni
  väljundprojektsiooni tensorid plokkides 14–52, kokku 39 tensorit
  626 GB sees. Avaldaja väitel keeldumised 100/100 pealt 2 peale;
  sõltumatu kordus puudub.
- **Fakt:** OrcaRouter võttis oma tuletise 03.12 maha ise, mitte
  Amazoni nõudel: litsentsi Exhibit A keelab mudeli muutmise
  ohutusjoonduse möödahiilimiseks. 06.12 seisuga ei leitud Amazoni
  avaldust, mahavõtmisnõuet ega tõlgendust; teised kolm perekonda
  jäid üles.
- **Teooria:** Ergo on litsentsi jõustamise katse kahes suunas
  korraga: 20M piir suurte hostijate vastu ja joonduse muutmise
  keeld tuletiste vastu. Mõlemad on seni paberil: hostijad kasvasid,
  abliterated kaalud jäid, üks tagasivõtmine tuli avaldaja enda
  lugemisest. Kui Amazon kunagi jõustab, on see esimene suur
  open-weights litsentsi kohtupraktika; kui ei jõusta, on piir
  signaal, mitte reegel. Registrile väli: litsentsi jõustamise
  sündmus kuupäevaga (nõue / tagasivõtmine / vaikus).

## 4. Kvantiseerimise hind: GGUF jõudis, kvaliteet kukkus

- **Fakt:** 01.12 ei olnud GGUF-i, llama.cpp tuge ega Ollama kohalikku
  ehitust; umbes tosin kolmanda osapoole repot ilmus esimesel
  päeval, enamik null allalaadimisega, kolm abliterated/uncensored
  sildiga. Vajadus oli 4x GB300, 8x H200 või 2x DGX Station 32K
  kontekstiga.
- **Fakt:** Hiljem ilmus naghs/Ergo-IQ2_XXS-GGUF: 304,5 GB,
  2,20 bitti kaalu kohta, eksperdid IQ2_XXS, ülejäänu Q8_0/F32,
  imatrix kalibreerimisega. Mõõtmine avaldaja poolt (870 sõna
  tekst, 504 positsiooni): perplexity 4,21 kvantiseeritud vs 1,99
  release'i kaalud, sama top-token 74,0%, KL keskmine 0,71.
  Arvutusena perplexity 2,12x halvem. Valim on väike, aga vahe on
  veapiiridest väljas; avaldaja ise hoiatab kvaliteedi eest.
- **Tõenäoline:** 1,1T MoE eksperdid ei mahu 2 biti sisse ilma
  suure kaota; kogukonna GGUF on olemasolu tõend, mitte kasutus-
  kõlblik kohalik mudel. Võrdlus pakiga 43: eesti kvantiseerimise
  kõver Q4 +2,79% ja Q3 +10,51% perplexityt — Ergo IQ2 kaotus on
  suurusjärgu võrra suurem, sest bittide arv on väiksem ja
  eksperdid on mudeli keha.

## 5. Turbo hind ja Safety Report: mõlemad ikka puudu

- **Fakt:** Turbo on riistvara, mitte kaalud: Trainium3 (prefill)
  + Trainium3SR SRAM-kiip (decode), üle 400 tok/s pealt 2200 tok/s
  peale, arvutusena umbes 5,5x. Piiratud preview alates 01.12,
  mahtu lubati järgmistel kuudel juurde. 17.12 seisuga eraldi Turbo
  hinda ei leitud; Bedrocki tavahind 1/3 USD kehtib standardrežiimile
  ja Amazon ütleb, et see ei ole tutvustushind. Trainium3 jõuab
  välisklientideni 2027 väitel; kas Turbo kiirus on Amazoni monopol,
  selgub siis.
- **Fakt:** Ergo Frontier Model Safety Report on 17.12 seisuga ikka
  "forthcoming": HF kaart ja teisejärgulised kokkuvõtted kordavad
  lubadust, raportit ennast otsing ei leidnud. Amazon ütleb, et
  hindas kahjulikku sisu, agendi käitumist ja privaatsust ning
  kasutas spetsialiseerunud firmasid Offensive Cyberoperations,
  CBRN, Loss of Control ja Harmful Manipulation hindamiseks;
  hindajate nimesid ja skoore ei ole avaldatud. Tehnilist raportit
  samuti ei ole.
- **Fakt:** Sõltumatu mõõtmine on olemas vähemalt ühes kohas:
  Gray Swan Frontier Hazard Tracker, Ergo-1.0 Indirect Prompt
  Injection Benchmark 2.0, ASR@10 42,5% (01.12 kirje). See on
  välise mõõtja arv, mitte Amazoni raport.
- **Teooria:** Kaalud anti välja enne raportit: avatus kaaludes,
  suletus hindamises. Järjekord on vastupidine Anthropicu mudelile
  pakist 50, kus raportid on olemas ja kaalud kinni. Register vajab
  kahte eraldi kuupäeva: kaalude release ja ohutusraporti release;
  vahe pikkus on ise mõõdik.

## 6. Teadmiste piir mai versus juuni

- **Fakt:** Lahknevus püsib 17.12 seisuga: HF mudelikaart ütleb
  juuni 2026, Bedrocki mudelikaart mai 2026. Mõlemad on Amazoni
  algallikad release'i päevast; parandust ega selgitust ei leitud.
  Kolmandad osapooled kopeerivad selle, kumma esimesena nägid:
  kataloogid näitavad 2026-05 ja 2026-06 läbisegi.
- **Tõenäoline:** Üks kuu on treeningu lõpp, teine post-trainingu
  või andmete külmutus, aga Amazon ei ole öelnud, kumb. Kuni
  selgituseni on registris õige kirje "2026-05 / 2026-06,
  algallikad lahknevad", mitte ühe valimine. Sama muster nagu
  pakis 33: sama nimi, kaks pinda, erinev sisu.

## 7. Uudiste kontroll 17.12

- **Fakt:** Uut lipulaeva ei ilmunud. Hydra 1 Flash, Gemini
  Titanium, Live Duplex 1 ja Sabi-Noema-1.5 on juba järjekorras
  või pakkides. Uus leid: MinervaE-20B-A3B (SapienzaNLP +
  Babelscape, Itaalia) base ja instruct kaalud HF-il 16.12,
  Apache 2.0, 20,49B kokku / 3,4B aktiivne MoE, umbes 8,25T
  tokenit 24 EL keeles, inglise ja itaalia pivotid umbes kolmandik
  kumbki, ülejäänud kolmandik 22 keelt koos eesti keelega +
  matemaatika ja kood, kontekst 65 536 pärast 50B tokeni
  pikendust. Instructi post-training on inglise-itaalia tasakaalus;
  teiste keelte käitumine on kaardil kirjeldamata. Eesti number
  puudub. Järjekorda teemana 411.

## 8. Arvud koos loendusmeetodiga

| Arv | Meetod | Kuupäev |
|---|---|---|
| 6 välispakkujat OpenRouteris | teisejärguline loendus, esimesed 2 päeva | 02.12.2026 |
| 17 endpointi / 14 pakkujat | OpenRouter avalik API, teisejärguline | 15.12.2026 |
| 10 serveerimiskohta, hind 0,6375–1,10 sisend | kataloogiloendus | 17.12.2026 |
| 4 abliterated perekonda, 3 üles / 1 tagasi | HF inventuur, alampiir | 04.12.2026 |
| 39 muudetud tensorit 626 GB sees | avaldaja meetodikirjeldus | 01.12.2026 |
| GGUF 304,5 GB, perplexity 4,21 vs 1,99 | avaldaja mõõtmine, 504 positsiooni | dets 2026 |
| Turbo 2200 vs üle 400 tok/s, hind puudub | Amazoni väide, preview | 01.–17.12.2026 |
| Safety Report 0 lehekülge avaldatud | otsing algallikast ja uudistest | 17.12.2026 |

## Allikad

- https://huggingface.co/naghs/Ergo-IQ2_XXS-GGUF
- https://deepentresearch.com/en/journal/amazon-ergo-uncensored
- https://getcoretech.net/articles/amazon-ergo-licence-uncensored-builds-no-enforcement
- https://www.airealist.ai/p/amazon-ergo-license-bedrock-clause
- https://www.noothropic.com/en/blog/amazon-ergo-open-weights
- https://www.the-ledger.net/events/amazon-ergo-open-weights
- https://www.modemguides.com/blogs/ai-infrastructure/run-amazon-ergo-locally-hardware-reality-check
- https://www.swanbase.co/en/blog/amazon-ergo-pricing-open-weights-model/
- https://marginaltoken.com/model/amazon/ergo-1.0/
- https://omnivaro.net/models/amazon/ergo-1.0
- https://qisuanai.com/blog/aws-reinvent-2026-trainium4-vera-rubin-gpu-cost/
- https://grayswan.ai/hazards/models
- https://fable5.top/amazon-ergo
- https://huggingface.co/sapienzanlp/MinervaE-20B-A3B-Base
- https://huggingface.co/sapienzanlp/MinervaE-20B-A3B-Instruct
- https://shiftainews.com/news/2026-12-17-minervae-20b-open-european-model/

## Uued järjekorda

411. MinervaE-20B-A3B kaart ja eesti mõõtmine: 24 EL keelt pivotitega, eesti osa kolmandiku sees arvuna, EstLLM 8 testi instruct peal, tokenizeri eesti hind, post-training andmete ja retseptide avatus (17.12.2026 uudised, pakk 120).
412. Ergo litsentsi jõustamise jälg 2027-01: kas Amazon nõuab 20M lepingut mõnelt hostijalt või abliterated repode mahavõtmist, Safety Reporti ja Turbo hinna ilmumine, teadmiste piiri parandus (pakist 120).
413. Ergo tuletiste HF API loendus: base_model silt ja nimeotsing eraldi, mitu GGUF/fine-tune/abliterated repot, allalaadimised, litsentsisildid tuletistel versus vanema oma litsents (pakist 120, ühendab paki 73 meetodiga).
