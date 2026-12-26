# Pakk 150 — Tencent DSpine2: mustandmudel teise firma mudelile, kiirus ilma ajata

Kuupäev: 2026-12-18. Järjekorra teema 13 (uued huvitava omadusega mudelid
uudistest). Sildid: Fakt / Tõenäoline / Teooria.

## Lühidalt

**Fakt:** Tencent avaldas 18.12.2026 Hugging Face'is mudeli
`tencent/Qwen4-35B-A3B-DSpine2-b8`: 0,6B mustandmudel (draft model)
spekulatiivseks dekodeerimiseks Alibaba Qwen4-35B-A3B kõrvale, Apache 2.0.
See ei vasta küsimustele ise. Ta pakub seitse tokenit ette, Qwen4 kontrollib
need ühe läbimisega ja võtab vastu nii palju, kui sobib. Väljund on sama,
mis Qwen4 üksi annaks; võit on ainult kiirus.

**Fakt:** tootja mõõtmisel tuleb ühe kontrollsammu kohta keskmiselt 4,02
tokenit, pika konteksti (64K–128K) juures 5,12. Arv seestpoolt: boonustoken
on Qwen4 enda oma, seega mustandi seitsmest ettepanekust läheb keskmiselt
läbi 3,02 ehk arvutusena 43,1%, pika konteksti juures 4,12 ehk 58,9%.

**Fakt:** seinakella kiirust (tokenit sekundis, viivitus) kaart ei anna.
Võrdlusmudelit ka ei ole: ei Qwen4 enda MTP-moodulit, ei DSpine esimest
versiooni, ei konkurendi mustandit. Number 4,02 üksi ei ütle, kui palju
kiirem vastus kohale jõuab.

**Teooria:** huvitav ei ole siin üks mustand, vaid mustandite turg: üks
labor treenib kiirendusmudeli teise labori mudelile ja avaldab selle avatud
litsentsiga. DSpine perekonna kolm sihtmudelit on kõik Qweni omad. Mudeli
kaardile on vaja uut välja: millise sihtmudeli jaoks, millise versiooni
külge kinnitatud, ja kas sihtmudeli uuendus mustandi katki teeb.

## Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | Qwen4-35B-A3B-DSpine2-b8 (repo `tencent/Qwen4-35B-A3B-DSpine2-b8`) |
| Firma / riik | Tencent / Hiina |
| Sihtmudel | Qwen4-35B-A3B (Alibaba Qwen, Hiina), serveerimisnäites FP8 variant |
| Release | 2026-12-18 (HF repo loodud 17.12, kaart avaldatud 18.12) |
| Tüüp | mustandmudel spekulatiivseks dekodeerimiseks, iseseisvalt ei genereeri |
| Parameetrid | 0,6B; arvutusena 1,7% sihtmudeli 35B kogumahust, 20% selle 3B aktiivsest osast |
| Blokk | 8 tokenit: 1 ankur + 7 ettepanekut (nimes b8) |
| Treening | 128K tokeni järjestustel; andmete koosseis ja maht avaldamata |
| Kontekst serveerimisel | näites 131 072, kuni 32 paralleelset päringut, TP 1/2/4/8/16 |
| Juurdepääs / litsents | kaalud HF-il, Apache 2.0; hostitud API puudub, jookseb SGLang 1.0.0 pistikprogrammi peal, vaja FP8 toega CUDA GPU-d ja Python 3.11+ |
| Äpid / kasutus | Qwen4 serveerimine SGLangis, algoritmi nimi kaardil DSPINE2 |
| Huvitav omadus | jagab sihtmudeli hõreda tähelepanu (QSA) KV-vahemälu ja loeb selle Gated DeltaNet olekuid õpitud värava kaudu (CLSM) |
| Päritolu | DSpine perekonna teine põlvkond; esimene versioon Qwen3-8B ja Qwen3.8-27B jaoks, blokk 16 |
| Staatus | elus, värske; sõltumatu kordus puudub |
| Silt | Fakt (tootja kaart ja repo); kiiruse suurus Teooria, kuni seinakell mõõdetud |

Allikad: mudelikaart https://huggingface.co/tencent/Qwen4-35B-A3B-DSpine2-b8
ja kood https://github.com/Tencent/DSpine (loetud 18.12.2026).

## Kuidas see töötab, kolm nimetatud osa

**Fakt** (kaardi sõnastus, detailid avaldamata):

1. **CLSM (Complementary Linear-Sparse Memory):** mustand ei hoia oma
   täielikku vahemälu. Ta jagab sihtmudeli hõreda tähelepanu KV-vahemälu ja
   lisab õpitud väravaga infot sihtmudeli Gated DeltaNet olekutest. See
   tähendab, et mustand on seotud sihtmudeli sisemise ehitusega, mitte ainult
   selle väljundiga.
2. **SDCB (Spherical Dynamic Codebook Bridge):** kihtide vahel liiguvad
   oodatavate tokenite embeddingud fikseeritud lühinimekirja ja dünaamiliselt
   valitud sõnavaraklastrite kaudu.
3. **Causal Tail Corrector:** paralleelselt genereeritud kandidaadid
   hinnatakse uuesti järjest, üks positsioon korraga, ankru ja varasemate
   ettepanekute põhjal.

**Fakt:** DSpine esimese põlvkonna idee (arXiv:2609.36173, repo README):
mustand genereerib paralleelselt, iga kiht annab iga positsiooni ennustatud
tunnuse järgmisele edasi, nii modelleeritakse tokenite sõltuvust sügavuse
kaudu, mitte järjest genereerides.

## Arvud ja nende lugemine

Tootja mõõtmine, temperature=0,6, top_p=0,95, top_k=20. Ühik: tokenit ühe
kontrollsammu kohta, boonustoken sees (kaardil eraldi märgitud).

| Ülesanne | Tokenit / samm | Mustandi läbilask arvutusena (miinus 1, jagatud 7-ga) |
|---|---:|---:|
| Koodi redigeerimine | 4,82 | 54,6% |
| Tööriistakutsed | 4,73 | 53,3% |
| Matemaatika | 4,19 | 45,6% |
| Koodi genereerimine | 4,11 | 44,4% |
| JSON ja SQL | 4,02 | 43,1% |
| Pika dokumendi QA | 3,96 | 42,3% |
| Teadmiste QA | 3,56 | 36,6% |
| Vestlus ja kirjutamine | 3,37 | 33,9% |
| Keskmine | 4,02 | 43,1% |

| Kontekst | Tokenit / samm | Läbilask arvutusena |
|---|---:|---:|
| 0–4K | 3,76 | 39,4% |
| 4K–16K | 3,88 | 41,1% |
| 16K–32K | 4,15 | 45,0% |
| 32K–64K | 4,47 | 49,6% |
| 64K–128K | 5,12 | 58,9% |

**Fakt:** mustand on kõige kasulikum seal, kus tekst on kõige ennustatavam:
koodi redigeerimine ja tööriistakutsed üleval, vaba vestlus all. Vahe
ülemise ja alumise vahel on arvutusena 1,43x.

**Tõenäoline:** pika konteksti tõus (3,76 pealt 5,12 peale, arvutusena
+36,2%) tuleb sellest, et pikas dokumendis on rohkem korduvat ja
kopeeritavat materjali ning mustand loeb sihtmudeli vahemälu otse. Kaart
põhjust ei nimeta; see on meie tõlgendus, mitte tootja väide.

**Fakt:** mida kaardil ei ole: andmekomplektide nimed ülesannete taga,
GPU tüüp, partii suurus, seinakella läbilase, viivitus, võrdlusrida.
Sõltumatut kordust 18.12 seisuga ei leitud.

## Võrdlus perekonna varasemate ridadega

**Fakt** (Tencenti repo README ja Qwen3.8-27B mustandi kaart, tootja
mõõtmised):

| Sihtmudel | Mustand | Blokk | Vastuvõtt | Läbilase |
|---|---|---:|---|---|
| Qwen3-8B | DSpine | 16 | keskmine 7,83 (T=0), DFlash2 7,55, DSpark 7,44 samal andmel ja eelarvel | avaldamata |
| Qwen3.8-27B | DSpine (2,03B, 5 kihti) | 16 | GSM8K 7,20 (T=0) ametliku DFlash2 5,69 vastu | WorkBuddy Code 686,23 tok/s, arvutusena 2,71x ilma mustandita ja 1,16x DFlash2 vastu |
| Qwen4-35B-A3B | DSpine2 (0,6B) | 8 | keskmine 4,02 (temp 0,6) | avaldamata |

**Fakt:** blokk läks 16 pealt 8 peale ja mustand 2,03B pealt 0,6B peale,
kuigi sihtmudel kasvas. Vastuvõtuarve ei saa otse võrrelda: eri sihtmudel,
eri blokk, eri temperatuur, eri ülesanded.

**Teooria:** väiksem blokk on odavam iga sammu peal: vähem ettepanekuid,
mida kontrollida ja ära visata. Kui läbilask on 43,1%, visatakse keskmiselt
ligi neli ettepanekut seitsmest ära; nende arvutamine maksab aega ja
energiat. Optimaalne blokk sõltub sihtmudeli sammu hinnast, mitte ainult
vastuvõtust. Seepärast on seinakella puudumine kaardil tõeline auk, mitte
vorminõue.

## Nime ja marsruudi lahknevused

**Fakt:** kolm kohta, kus nimi liigub:

1. HF repo on `Qwen4-35B-A3B-DSpine2-b8`, repo README toetatud mudelite
   tabelis on `tencent/Qwen4-35B-A3B-DSpine2` ilma b8-ta.
2. Mudelikaardi serveerimiskäsk kasutab algoritmi nime DSPINE2, repo
   README Qwen4 näide DSPINE.
3. Pistikprogramm paigaldatakse GitHubi commiti külge kinnitatuna
   (eeca6fc...), mitte versiooninumbriga paketina.

**Tõenäoline:** need on värske release'i õmblused, mitte kaks eri mudelit.
Aga registris on see sama muster nagu pakis 147: jaotuskanali ja nime
kuupäevad tuleb kirja panna eraldi, sest kasutaja kopeerib käsu ühest
kohast ja repo teisest.

## Miks see atlasele oluline on

**Teooria:** mustandmudel on oma klass, nagu otsustusmudel pakis 36 ja
õpetajamudel pakis 97. Tal on oma kaart, oma litsents, oma treening ja oma
mõõdupuu (vastuvõtt, mitte benchmarki skoor), aga tal ei ole iseseisvat
väljundit. Loenduses tekib küsimus: kas 0,6B mustand on mudel samas reas
nagu 35B sihtmudel? Epoch ja HF loendavad mõlemad üheks. Meie registris
vajab mustand välja: sihtmudel ja selle versioon, blokk, vastuvõtt koos
boonustokeni märkusega, seinakella kordaja ja see, kas võrdlus on sihtmudeli
enda MTP-mooduli vastu tehtud.

**Fakt:** Qwen4-35B-A3B enda kaardil on ülevaadete järgi 2B
multi-token-prediction moodul sees. Tencent ei võrdle DSpine2 seda
sisseehitatud mooduliga. **Teooria:** just see võrdlus otsustab, kas väline
mustand on vajalik või ainult võimalik: sisseehitatud moodul ei vaja teise
firma kaalu ega pistikprogrammi.

**Teooria:** laboritevaheline mustand on ka sõltuvuse kaart. Kui Alibaba
uuendab Qwen4 checkpointi, võib Tencenti mustand vaikselt halvemaks minna
või katki minna, sest CLSM loeb sihtmudeli sisemisi olekuid. Kiirenduskiht
teise firma mudeli peal on ühtlasi hoolduskohustus ilma lepinguta.

## Eesti nurk

**Fakt:** eesti keele vastuvõttu kaardil ei ole, keelte nimekirja ka ei ole.
Mustandi kasu sõltub teksti ennustatavusest sihtmudeli jaoks; eesti
käändevormid ja liitsõnad teevad järgmise tokeni raskemaks kui inglise
koodis. **Teooria:** eesti vestluse läbilask jääb tõenäoliselt alla
inglise vestluse 33,9% rea, aga seda ei tea enne mõõtmist.

Mõõtmisprotokoll järjekorda (teema 526): Qwen4-35B-A3B-FP8 SGLangis
DSpine2-ga ja ilma, samal GPU-l, kolm tekstiliiki (eesti vestlus, eesti
koodikommentaaridega kood, inglise vestlus kontrollina), igaüks 20 prompti,
mõõta vastuvõtt, tokenit sekundis ühe kasutajaga ja 32 kasutajaga, ning
väljundi identsus ilma mustandita jooksuga. Vajab GPU masinat.

## Uudiste kontroll 18.12

**Fakt:** muud 17.–18.12 release'id on pakkides 139–149 kaetud (Mistral 5,
Inkling Interaction, Grok teekaart, Granite Switch, Realita, MAI Cyber,
EmbeddingGemma biomed, Muse Video/Image/Voice, MolmoWeb 2, Relic, Locai).
Katmata ja järjekorda: Cohere North Code (17.12, platvorm koos avaldamata
kübermudeliga, teema 528) ja NVIDIA Nemotron 3.5 Transcribe araabia
prompti katse (18.12, WER 56,55 pealt 45,27 peale prompti keele vahetusega,
teema 529). Uut katmata lipulaeva 18.12 ei ilmunud.

## Allikad

- Mudelikaart: https://huggingface.co/tencent/Qwen4-35B-A3B-DSpine2-b8
- Kood ja perekonna tabelid: https://github.com/Tencent/DSpine
- Qwen3.8-27B mustandi kaart (võrdlusridade jaoks):
  https://huggingface.co/tencent/Qwen3.8-27B-DSpine-b16/blob/main/README.md
- Ülevaade, sõltumatu lugemine: https://aiholics.com/tencent-dspine2-b8-qwen4-speculative-decoding/
- Cohere North Code teade: https://cohere.com/blog/introducing-north-code
