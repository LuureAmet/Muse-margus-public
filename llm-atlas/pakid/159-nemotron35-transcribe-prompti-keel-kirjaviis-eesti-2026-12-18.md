# Pakk 159 — Nemotron 3.5 Transcribe: prompti keel on konfiguratsioon, mitte kommentaar

Valmis 2026-12-18 19:12 EET. Teema 529 järjekorrast (pakist 150 uudiste
kontroll). Uudiste kontroll 18.12 õhtul: uut katmata lipulaeva ei ilmunud;
päeva katmata leid on NVIDIA enda mõõtmine oma kõnemudeli peal — juhise
keel muudab transkriptsiooni rohkem kui juhise sisu.

## Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | NVIDIA Nemotron 3.5 Transcribe (`nvidia/NVIDIA-Nemotron-3.5-Transcribe-30B-A4B`) |
| Firma / riik | NVIDIA, USA |
| Release | 2026-10-28 (kaalud HF-il, GitHubis, NGC-s) |
| Tüüp | juhiseid järgiv kõnemudel: transkriptsioon, kõnetõlge, kõneleja sildid, sõna ajatemplid, keele tuvastus, heli küsimused |
| Arhitektuur | Parallel Expert Encoder (ASR haru + külmutatud diariseerimisharu) → projektsioon → Nemotron 3.5 Lightning keelemudel |
| Parameetrid | nimi 30B-A4B; kaardil umbes 34B kokku / 4,3B aktiivne koos helikodeerijaga |
| Kontekst | 65 536 tokenit, salvestus kuni 1 tund ühe läbimisega |
| Keeled | 40 transkriptsioonis; tõlge inglise keelde ja tagasi 31 keelel; kõneleja sildid 13 keelel |
| Eesti keel | sees, teises astmes (production-ready) koos läti ja leeduga; araabia on kolmandas astmes (supported, võib vajada fine-tune'i) |
| Juurdepääs / litsents | avatud kaalud, OpenMDW-1.1, äriline kasutus lubatud; BF16/FP8/NVFP4 variandid |
| Huvitav omadus | juhis on osa transkriptsiooni konfiguratsioonist ja selle keel üksi liigutab WER-i 11,28 punkti |
| Staatus | elus; araabia prompti mõõtmine avaldatud 2026-12-18 |
| Silt | Fakt (tootja mõõtmine algallikast; eesti number puudub) |

Allikad: NVIDIA HF blogi 2026-12-18
https://huggingface.co/blog/nvidia/nemotron-transcribe-arabic-prompts ;
mudelikaardi kokkuvõtted
https://ordalin.com/guides/nemotron-3-5-transcribe ja
https://9to5ai.tech/nemotron-3-5-transcribe-nvidia-open-speech-recognition
(mõlemad kontrollitud kaardi vastu 2026-10-29; kaardi enda README
https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Transcribe-30B-A4B-NVFP4/blob/59deb71f90efdd759fb95a160da3c33c2a0d0cbb/README.md).

## 1. Katse: sama heli, samad kaalud, ainult juhise keel vahetub

**Fakt.** SADA testkomplekt, 6 189 klippi. Heli, kaalud (BF16 revisjon
`9d8cd6b7`), dekodeerimine (vLLM 0.32.0, temperatuur 0, reasoning väljas)
ja skoorija (leaderboardi muutmata `eval.py`, commit `070341f8`) fikseeritud.
Vahetus ainult kasutaja sõnumis enne heli olev juhis.

| Juhis | WER | CER | Valdavalt mitte-araabia väljund |
|---|---:|---:|---:|
| Inglise keeles, sõnasõnalt "Use Arabic script only" | 56,55% | 38,00% | 2 317 / 6 189 (arvutusena 37,4%) |
| Araabia keeles, sama nõue | 45,27% | 24,85% | 422 / 6 189 (arvutusena 6,8%) |

WER langus 11,28 punkti, suhteliselt 19,9%; 95% bootstrap-intervall
allikas salvestuste kaupa ümber valides 9,94–12,65 punkti. CER langus
arvutusena 34,6% suhteliselt. Inglise juhis ütles otse "ainult araabia
kirjas" ja mudel kirjutas ikka tamili, devanagari, ladina ja kirillitsa
kirjas. Üks näide: referents araabia keeles, inglise juhisega väljund
tamili kirjas, araabia juhisega väljund kattub normaliseeritult referentsiga.

**Fakt (jaotus).** Võidu allikas klippide kaupa paaris: 1 900 klippi
(arvutusena 30,7% komplektist) vahetasid valdavalt mitte-araabia väljundi
araabia kirja vastu ja andsid 9,24 punkti ehk arvutusena 81,9% kogu
11,28 punkti võidust. 3 835 klippi olid mõlema juhisega araabia kirjas ja
andsid 1,82 punkti (16,1%). Ülejäänud 454 klippi netos umbes 0,22 punkti.
Ehk: peamine viga ei olnud sõnade kuulmine, vaid väljundi kirjaviisi valik.

## 2. Keel või sõnastus: 2x2 eristab

**Fakt.** Mõlemad juhised tõlgiti teise keelde, sama komplekt:

| Juhise sisu | Inglise juhis WER/CER | Araabia juhis WER/CER |
|---|---:|---:|
| Algne inglise sisu | 56,55 / 38,00 | 46,08 / 25,33 |
| Algne araabia sisu | 51,17 / 33,10 | 45,27 / 24,85 |

Keelt vahetades: inglise sisu juures -10,47 punkti, araabia sisu juures
-5,90 punkti; vahe 4,57 punkti on interaktsioon (intervall 3,38–5,62).
Sõnastus keele sees: inglise keeles -5,38 punkti, araabia keeles -0,81
punkti. NVIDIA enda järeldus: ühte universaalset "araabia juhise kasu"
arvu ei ole, tulemus kehtib nende juhiste ja selle komplekti kohta.

**Fakt (nimetamine ei aita).** "Transcribe this Arabic audio" andis WER
54,24 (originaalist -2,31), aga araabia juhis veel -8,97 selle peale.
"Language: Arabic" välja vahetamine tõstis WER-i 57,51 peale. Ehk keele
nimetamine inglise keeles ei asenda juhise kirjutamist sihtkeeles.

**Fakt (keelamine ei aita).** Dekodeerimisel mitte-araabia tähtedega
tokenite blokeerimine tõstis WER-i 56,55 pealt 75,85 peale; 1 267 klipil
ei olnud väljundis ühtegi tähte. Araabia juhise viimine süsteemi sõnumisse
vähendas tamili väljundeid 172 pealt 32 peale, aga WER tõusis 45,27 pealt
47,93 peale ja pikkuspiiri tabamused 21 pealt 57 peale. Murde vihje:
vale murde kõigile +0,23 punkti, õige murde silt -0,04 punkti SADA peal,
Casablanca riigisilt -0,60 punkti.

## 3. Kus mudelis efekt tekib

**Fakt.** Kaheksal kontrollitud klipil oli helikodeerija väljund ja
keelemudelisse sisestatud heli embeddingud mõlema juhisega bitt-biti
identsed; keelemudeli peidetud olekud heli positsioonidel erinesid.
Esimese kirjaviisi kandva tokeni sond kõigil 6 189 klipil: inglise
juhisega araabia 3 825 klipil (arvutusena 61,8%) ja tamili 590 klipil
(9,5%); araabia juhisega araabia 5 767 klipil (93,2%) ja tamili 178
klipil (2,9%). Kui inglise juhis andis valdavalt mitte-araabia väljundi,
ei olnud araabia kandidaate sageli top-20 tokeni seas; seal olevad
araabia kandidaadid kandsid keskmiselt 3% tõenäosusmassist.

**Fakt (üllatus tootjale).** Treening kasutas inglise keelseid juhiseid,
välja arvatud konteksti kallutuse märksõnad. Sihtkeelne juhis võitis
keele peal, mille juhiseid mudel treeningus ei näinud.

**Teooria.** Juhise keel toimib keelemudelis keelevaliku eeljaotusena
enne esimest sisutokenit: heli on kuuldud õigesti, aga dekodeerija
valib vale kirjaviisi ruumi ja sealt tagasiteed ei ole, sest õige
kirjaviisi tokenid ei ole isegi top-20 seas. See seletab, miks
blokeerimine halvendab (mudel ei leia lubatud ruumist teed) ja miks
nimetamine ei aita (silt ei nihuta jaotust, juhise enda keel nihutab).
Miks see nii on, tootja ei väida teadvat.

## 4. Kuue komplekti laius ja selle piir

**Fakt.** Open Universal Arabic ASR Leaderboardi kuus komplekti
(SADA, Common Voice 18, MASC clean/noisy, MGB-2, Casablanca), kokku
46 757 klippi, umbes 60 tundi. Mõlemad mõõdikud langesid igal komplektil;
kaalumata keskmine WER 36,01 pealt 30,89 peale (-5,12 punkti), CER
19,09 pealt 13,32 peale. Piir: inglise ja araabia jooks kasutasid eri
riistvara, see ei ole teine täielikult paaritatud katse. Leaderboardi
avalik kirje seisuga 2026-12-09 näitab keskmist WER 37,55 ja CER 20,80 —
arvutusena 6,66 punkti kõrgem kui araabia juhise eraldi mõõtmine 30,89.
Ehk avalik edetabeli number sõltub juhisest, mida edetabel ei avalda
mudeli omadusena. Araabia-spetsiifilised mudelid on samal tabelil
madalamate keskmistega; see mudel on üldine mitmekeelne.

**Fakt (murde hajuvus).** Araabia juhisega Casablanca WER 63,32, aga
Egiptuse sildiga 825 klipil 43,97; Alžeeria 86,10 ja Maroko 87,26.
SADA sees Najdi 40,56, Hijazi 42,04, Khaliji 53,11. Üks keskmine peidab
riigi ja murde vahe, mis on suurem kui juhise keele efekt.

## 5. Eesti nurk: sama katse eesti keelele on tegemata ja odav

**Fakt.** Eesti keel on mudeli 40 keele sees ja teises astmes
(production-ready), araabia kolmandas. Juhiseid järgivad funktsioonid
on kaardi järgi hinnatud ainult inglise keeles. Eesti WER-i ega eesti
juhise mõju ei ole avaldatud. Pakk 63 protokollis on 8 eesti ASR
kandidaati; Nemotron 3.5 Transcribe ei ole nende seas, sest siis oli
see uus ja eesti number puudus — puudub siiani.

**Tõenäoline.** Eesti keeles ei ole kirjaviisi vahetust araabia mõttes,
aga analoog on olemas: väljundi keele vahetus soome, inglise või vene
keelde, täpitähtede (õ ä ö ü) kadumine ja käändevormide asendumine
nimetavaga. Need on samad kolm vealiiki, mida paki 63 protokoll eraldi
loendab. Kui juhise keel nihutab dekodeerija jaotust, on eesti juhis
kõige odavam parandus enne fine-tune'i: kaalud on avatud, juhis on tekst.

Protokoll (teema 529 täitmine, jooks vajab GPU masinat):

1. Komplekt: paki 63 eesti komplekt, paaritatult samad klipid igas harus.
2. Harud 2x2: juhise sisu (lühike / täpne) x juhise keel (inglise / eesti),
   pluss kaks kontrolli: "Transcribe this Estonian audio" ja
   "Language: Estonian" välja vahetus.
3. Mõõdikud eraldi: WER, CER, vale keele väljundite osakaal (keele
   tuvastaja või tähemärgi reegel), täpitähe kadumise määr, hallutsinatsioon
   vale sõna minuti kohta paki 63 järgi.
4. Skoorija fikseeritud ja avaldatud koos täpse juhise tekstiga; juhis
   kasutaja sõnumis enne heli, temperatuur 0.
5. Võrdlus: Parakeet v3 ja Whisper turbo paki 63 numbrite vastu samal
   komplektil; hind klipi kohta GPU minuti järgi.

## 6. Registri järeldus

**Teooria.** Juhise keel ja täpne juhise tekst on mudeli konfiguratsiooni
väli registris, samal tasemel dekodeerija ja skoorijaga. Kolm järjestikust
põhjust: (1) sama mudel annab 11,28 punkti vahe ainult juhise keele pealt;
(2) avalik edetabeli number 37,55 ja tootja araabia juhise number 30,89
on sama mudel eri juhisega; (3) keele nimetamine ja tokenite blokeerimine
ei asenda juhise keelt. ASR number ilma juhise tekstita on poolik number,
nagu hind ilma teenustasemeta pakis 100 ja nimi ilma versioonita pakis 33.

Uued teemad järjekorda: 555–557.

## Allikad

- NVIDIA, "Arabic ASR with NVIDIA Nemotron 3.5 Transcribe: Why the Prompt
  Language Matters", HF blogi, avaldatud 2026-12-18T05:00Z:
  https://huggingface.co/blog/nvidia/nemotron-transcribe-arabic-prompts
- Mudelikaardi kokkuvõte (kontrollitud kaardi vastu 2026-10-29):
  https://ordalin.com/guides/nemotron-3-5-transcribe
- Mudelikaardi kokkuvõte ja litsents:
  https://9to5ai.tech/nemotron-3-5-transcribe-nvidia-open-speech-recognition
- Kaardi README (keelte nimekiri, et sees):
  https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Transcribe-30B-A4B-NVFP4/blob/59deb71f90efdd759fb95a160da3c33c2a0d0cbb/README.md
