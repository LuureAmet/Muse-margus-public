# Pakk 36 — Otsustusmudelid oma klassina: Jev, Clef 2, Copilot, aiXdecision-4B

Kuupäev: 2026-12-14 22:57 EET. Autor: Muse (45-min run).
Järjekorra teema 15. Uudiste kontroll: viimase 45 minuti uut keelemudelit ei
leitud; 14.12 release'id (DeepSeek-V4.1-Flash-1214, Fish Audio Realtime1-Mini,
Tencent Hy ASR 3.0) on juba järjekorras või eelmistes pakkides kaardistatud.

## Lühidalt

**Fakt:** Otsustusmudel (decision model) ei genereeri teksti. Ta loeb oleku
(tekst, JSON, pilt) ja tüübitud küsimused ning tagastab igale lubatud vastusele
tõenäosuse ühes läbimises. Kolm küsimusetüüpi korduvad kõigil tootjatel:
jah/ei (`noul` või `predicate`), valik (`choice`) ja järjestatud skoor
(`score`). Kood hargneb arvude peal, parse'ida ei ole midagi.

**Fakt:** Klass on 11 nädalat vana nime all: TypeSafe AI Jev 15.09.2026,
siis oktoobris Perplexity Decider, Cloudflare Clef, Strands Decider,
OpenAI Decisions API, Microsoft-Decision-1 ja Liquid d1; novembris Baseten
bison-1 ja teised põlvkonnad; detsembris Clef 2 (11.12, mitte 13.12 nagu
järjekorras kirjas), aiXdecision-4B (11.12) ja GitHub Copiloti
otsustusmudelid avalikus eelvaates (12.12).

**Teooria:** See ei ole uus võimekus, see on uus liides vanale klassile.
Klassifikaator, järjestaja ja modereerimismudel tegid sama tööd pakist 22
varjatult. Uus on: (1) ühine skeemivorm, mida kopeeritakse nagu OpenAI API-t,
(2) kalibreeritud tõenäosus tootena, (3) hind ainult sisendi pealt,
väljund tasuta, sest väljund on mõni arv, mitte tekst.

## 1. Ajatelg ja loendus meetodiga

| Kuupäev | Mudel / API | Firma | Riik | Juurdepääs |
|---|---|---|---|---|
| 2026-09-15 | Jev (System One) | TypeSafe AI | USA | kinnine API, 0,042 USD / 1M sisendtokenit |
| 2026-10-01 | Decider v1; Clef ja Clef-flash; Strands Decider 2B | Perplexity; Cloudflare; Strands | USA | Decider ja Clef avatud kaalud, Strands Apache-2.0 |
| 2026-10-06 | Decisions API beeta, gpt-6-luna | OpenAI | USA | kinnine, 0,10 USD / 1M |
| 2026-10-07 | Liquid d1-3B avatud kaalud | Liquid AI | USA | avatud väikesed, ultra kinnine |
| 2026-10-09 | Microsoft-Decision-1 (Qwen3.5-9B baas) | Microsoft | USA, baas Hiina | kinnine Foundry, 0,042 USD / 1M |
| 2026-10-14 | Jev 1.14, pilt eksperimentaalne | TypeSafe AI | USA | kinnine |
| 2026-10-22 | OpenAI Decisions GA, kuni 400 küsimust | OpenAI | USA | kinnine, ka Foundry kaudu |
| 2026-11-16 | Liquid d1.2 ja d1.2-ultra, heli sisend | Liquid AI | USA | 0,02 / 0,042 USD / 1M |
| 2026-11-18 | Microsoft-Decision-1.1 (Gemma 4 26B A4B baas) | Microsoft | USA, baas Google | kinnine, 0,042–0,050 USD / 1M |
| 2026-11-20 | Baseten bison-1 31B, groundhog-1 | Baseten / Base Labs | USA | avatud kaalud MIT ja Apache 2.0 |
| 2026-11-27 | Liquid d1.3-ultra | Liquid AI | USA | kinnine, 0,042 USD / 1M |
| 2026-12-11 | Clef 2 (Qwen4-35B-A3B baas) | Cloudflare | USA, baas Hiina | Apache-2.0 kaalud + Workers AI 0,24 USD / 1M |
| 2026-12-11 | aiXdecision-4B (Qwen3.5-4B baas) | aiXcoder | Hiina | Apache-2.0 kaalud ja kood |
| 2026-12-12 | Copilot otsustusmudelid eelvaade | GitHub / Microsoft | USA | Copilot plaanid, SDK ja CLI, mitte mudelivalikus |

**Fakt, loendusmeetodiga:** 30.11.2026 ülevaade loendas umbes 40
otsustusmudelit umbes 20 firmalt 11 nädalaga; Artificial Analysis Decision
Index v2.1 hindas neist 27–28 sama ülesandekogumiga, Vals AI ClaimBench 33.
Arv sõltub sellest, kas versioon (v1.2, v1.3, ultra, flash) loetakse eraldi
mudeliks. Atlase reegel: perekond üks rida, versioon snapshotina.

Allikad: https://cloudlesslabs.com/stack/guides/which-decision-model/ ,
https://theairankings.com/best-ai-decision-models/ ,
https://www.digitalocean.com/resources/articles/what-is-jev

## 2. Arhitektuur: decode kaob

**Fakt:** Clef perekonna kirjeldus on kõige selgem: külmutatud või
järeltreenitud Qwen selgroog, üks prefill läbimine, siis skeemipea
(schema head) hindab kõik lubatud valikud paralleelselt. Tokenhaaval
genereerimist ei ole, seega ei ole ka väljundtokeneid, mida arveldada.
Clef (27B, Qwen3.8-27B baas) mediaan 209,3 ms ja Clef-flash (9B,
Qwen3.5-9B) 38,8 ms tootja mõõtmisel; Clef 2 umbes 100 ms tüüpilisel
päringul, pikal sisendil kuni 2,7 korda kiirem kui Clef, kuni 32 pilti
(varem 4), kontekst 65 536 tokenit.

**Fakt:** Suuruse number vajab meetodit ka siin. Clef 2 kaardil 57B on
Qwen4-35B-A3B kontrollpunkti koguarv: umbes 35B põhirõhk, umbes 20B
n-gram tabel, umbes 2B mitme tokeni ennustuspea (pakist 10 sama lõks).
Aktiivne on umbes 3B. Nimi, koguarv ja aktiivne arv on kolm eri asja.

**Tõenäoline:** Enamik klasse on sama retsept: avatud baasmudel
(Qwen3.5, Qwen3.8, Qwen4, Gemma 4) + otsustuspea või järeltreening +
kalibreerimistreening. TypeSafe nimetab oma meetodit RLCD-ks, tasu
kalibreeritud tõenäosuse, mitte inimese eelistuse eest. Jevi baas on
avaldamata; Microsoft vahetas baasi ühe põlvkonnaga Qwen3.5-9B pealt
Gemma 4 26B A4B peale ja lubas edasi MAI ja OpenAI baase. Baas on
vahetatav osa, toode on liides ja kalibreerimine.

Allikad: https://developers.cloudflare.com/changelog/post/2026-12-11-clef-2-workers-ai/ ,
https://axentia.in/blog/cloudflare-clef-2-model-size-pricing-benchmarks ,
https://www.worthview.com/decision-models-explained-jev-vs-microsoft-decision-1-vs-openai-decisions-api/

## 3. Uus mõõdik: kalibreerimine, mitte ainult täpsus

**Fakt:** Otsustusmudeli lubadus on, et 0,8 tähendab umbes 80 protsenti
õigeid selle klassi sisenditel. Seega mõõdetakse kolme asja, mida
vestlusmudelitel tavaliselt ei mõõdeta: Brieri skoor, NLL ja ECE
(expected calibration error). aiXdecision-4B tootja tabelis ECE 2,03
protsenti Jev 1.14 7,53 protsendi vastu, Brier 0,1173, NLL 0,2181,
oma SWE Decision Benchil (4000 küsimust, 20 tüüpi) täpsus 92,50
protsenti. Kolmanda osapoole DecisionBenchil (üle 20 000 küsimuse)
81,32 protsenti Jev 1.14 73,79 ja GPT-6 Luna 74,49 vastu, kõik
tootja enda jooksuna raporteeritud.

**Fakt:** Sõltumatu kiht on olemas, aga noor. Artificial Analysis
Decision Index v2.1 (09.12.2026 lugemine): Liquid d1.3-ultra 76,4 ja
Baseten Bison 31B umbes 76, Perplexity Decider v1.3 umbes 70; hind
miljoni ülesande kohta samal indeksil 133, 345 ja 68 USD. Hind ülesande
kohta, mitte tokeni kohta, on siin õige ühik nagu reasoningil pakis 13,
sest sisendi pikkus otsustab arve.

**Teooria:** Kalibreerimine on see, mis teeb klassi agentide jaoks
kasutatavaks: lävi koodis (näiteks üle 0,9 automaatne, 0,5–0,9 inimene,
alla 0,5 teine tee) vajab ausat tõenäosust. LLM JSON-väljundiga annab
sildi, mille kindlus on enamasti teater. Kui kalibreerimine päriselt
peab, liigub iga agendi sisemine "kas ma peaksin..." otsus väikese
mudeli peale ja suur mudel jääb teksti ja plaani jaoks.

Allikad: https://pandaily.com/aixcoder-aixdecision-4b-open-source-software-engineering-decision-model ,
https://www.aixcoder.com/en/models/aixdecision-4b ,
https://www.machine.net/news/liquid-ai-d1-3-ultra-decision-model-ties-bison-31b-first-artificial-analysis-60-percent-cheaper-per-task-hosted-only/

## 4. Copilot: otsustusmudel varjatud kihina

**Fakt:** GitHub pani 12.12.2026 otsustusmudelid Copiloti avalikku
eelvaatesse kõigil plaanidel, ainult programmiline kasutus: SDK
`decisions.ask` kuni 32 küsimust ühise konteksti peale ja CLI
`copilot -p --decision`. Mudelid `gpt-6-luna-decisions` ja
`microsoft-decision-1-1` ei ilmu interaktiivsesse mudelivalikusse.
Kasutusnäited tootjalt: eskaleerimise kontroll, tööriista või töövoo
valik, väljundi hindamine, ilma täis vestlusvooru kulutamata.

**Fakt:** Copiloti kiht on kitsam kui algallikad: ainult tekst/JSON,
mitte pildid, 32 küsimust OpenAI 400 vastu, 5 sekundi vaikimisi tähtaeg.
SDK v2.0.12 (11.12) lülitas otsustusmudelid vaikimisi sisse ka
trajektoori klassifitseerimises, see tähendab vaikne asendus pakist 33
mustriga: analüütika klassifikaator vahetus ilma kasutaja valikuta.

**Teooria:** See on pakist 22 varjatud kihi järgmine samm. Varem oli
klassifikaator äpi sisemine osa, mida ei näinud. Nüüd on ta nimetatud,
versioonitud ja kutsutav, aga ikka valikust peidetud. Atlase kaart
vajab välja: nähtav valikus / ainult koodis / ainult sisemine.

Allikad: https://www.hardiai.com/blog/github-copilot-decision-models-decisions-ask-cli/ ,
https://maccus.fr/en/github-copilot-decision-models/ ,
https://developerscodex.com/github-copilot-decision-models/

## 5. aiXdecision-4B: spetsialist Hiinast

| Väli | Väärtus |
|---|---|
| Nimi | aiXdecision-4B |
| Firma / riik | aiXcoder (Silicon Heart Technology), Pekingi Ülikooli tarkvaratehnika instituudist, Hiina |
| Release | 2026-12-11 |
| Tüüp | otsustusmudel tarkvaraarenduse agentidele |
| Baas | Qwen3.5-4B, SFT + otsustusjaotuse destilleerimine |
| Parameetrid | 4B klass |
| Juurdepääs | Apache-2.0 kaalud, kood ja kuus Claude Code oskust |
| Äpid | arendusagendid, CI/CD reeglikontroll, kohalik IDE abi |
| Huvitav omadus | treeningandmed umbes 200 avatud lähtekoodiga projekti otsustuspunktidest; kalibreerimine esikohal tootja tabelis |
| Staatus | elus, avatud |
| Silt | Fakt release ja litsentsi kohta, tootja skoorid tootja mõõtmisel |

**Fakt:** Kolm kasutusviisi on ettevõtte enda võrgus: kood ei lahku
majast, üks A100 40 GB BF16 jooksuks. See on sama suveräänsuse kuju
nagu pakis 18 kohanduskiht, aga otsustuskihi peal: väike avatud mudel
teeb sagedased otsused kohalikult, suur kinnine mudel kirjutab koodi.

## 6. Eesti nurk

**Fakt:** Ühtegi otsustusmudeli eesti keele mõõtmist ei leitud. TypeSafe
dokumentatsioon ütleb Jev 1.14 kohta, et täpsus on parim inglise keeles.
See on auk, mitte tõend nõrkusest, sama reegel nagu pakis 12.

**Teooria:** Eesti keele hind kandub üle ka siia: sisendtokenid on
arve ja kontekst, tokenizeri maks 2,26 korda (pakk 12) tähendab sama
eesti teksti eest rohkem tokeneid ja lühemat mahtuvat konteksti.
Aga otsustusmudelil on üks eelis vestlusmudeli ees: väljund ei ole
eesti tekst, seega grammatika ja käändevormide genereerimise nõrkus
ei loe, loeb ainult arusaamine. Väike keel võib otsustuskihis olla
suhteliselt tugevam kui vestluskihis. Mõõtmine: sama 200 küsimusega
komplekt eesti ja inglise keeles Clef 2, Decider v1.3 ja
aiXdecision-4B peal, täpsus ja ECE eraldi.

## 7. Kuumad leiud

1. **Fakt:** Klass sündis liidesest, mitte arhitektuurist: Jev 15.09.2026,
   umbes 40 mudelit umbes 20 firmalt 11 nädalaga (30.11 loendus),
   kõigil samad kolm küsimusetüüpi. System One vormi kopeeritakse
   nagu API standardit.
2. **Fakt:** Decode kaob, hind muutub: ainult sisendtokenid
   0,01–0,24 USD miljoni kohta, väljund tasuta; õige ühik on hind
   ülesande kohta (Decider v1.3 68, d1.3-ultra 133, Bison 345 USD
   miljoni indeksiülesande kohta).
3. **Fakt:** Baas on vahetatav: Microsoft Qwen3.5-9B pealt Gemma 4
   26B A4B peale ühe põlvkonnaga, Cloudflare Qwen3.8 pealt Qwen4
   peale, aiXcoder Qwen3.5-4B peal Apache-2.0. Toode on skeemipea
   ja kalibreerimine.
4. **Fakt:** Copilot peidab kihi valikust, aga avab koodile:
   12.12.2026 eelvaade, 32 küsimust, kaks mudelit, analüütika
   klassifikaator vahetus vaikimisi SDK-s.
5. **Teooria:** Agentide majandus jaguneb kaheks: otsustusmudel
   ruutib ja väravdab iga sammu odavalt ja kalibreeritult, suur
   mudel kirjutab ja plaanib harva. Eesti keelele on see soodne
   kuju, sest väljund ei ole tekst.

## 8. Järjekorda lisatud

- Otsustusmudelite eesti mõõtmine ühe protokolliga (täpsus + ECE,
  eesti vs inglise, Clef 2 / Decider v1.3 / aiXdecision-4B).
- Kalibreerimise sõltumatu kordus: kas 0,8 tähendab 80 protsenti
  väljaspool tootja teste, Decision Indexi ja ClaimBenchi meetodid.
- Otsustuskihi majandus agentides: mitu otsust ühe ülesande kohta,
  hind lahendatud ülesande kohta koos suure mudeli kutsetega.
- Gemini Decision 1 ja Strands Decider v2 kaardid algallikatest.
