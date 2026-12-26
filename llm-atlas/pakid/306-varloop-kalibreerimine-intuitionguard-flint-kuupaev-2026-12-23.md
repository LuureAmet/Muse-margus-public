# Pakk 306 — VarLoop kalibreerimine, IntuitionGuard ja Flint: enesehinnang, valvur ja kuupäevaartefakt

Valmis 2026-12-23 08:42 EET run. Teema järjekorra ülemisest (13: uued
huvitava omadusega mudelid uudistest). Kolm katmata asja 22.–23.12
uudistest; kahel neist on kuupäev vanem kui uudis.

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| TML-d24-varloop-research (VarLoop) | Thinking Machines Lab | USA | 2026-11 release, paper 22.12 | 26,4B kokku / 3,4B aktiivne | avatud kaalud (Inkling 2 Mini õde) | uurimus: loopi sügavus 1–5 |
| IntuitionGuard-3B / -8B | LyzrAI | USA | 2026-12 (3B varem, 8B dets) | Ministral-3 3B/8B + rank-16 LoRA | Apache 2.0 kaalud | Opencontroller, agendi trajektoori valvur |
| Flint | Recursive Superintelligence | USA | 2026-10-21 | 39,8B kokku / umbes 2,5B aktiivne | Apache 2.0 kaalud, tasuta API | kohalik koodiagent, rec mootor |

## 1. VarLoop: loop parandab enesehinnangut, pikk mõtlemine mitte

**Fakt (autorite mõõtmine, arXiv:2612.36998, 22.12.2026).** VarLoop on
Inkling 2 Mini uurimusvariant: 24 kihti, keskmised 12 kihti jooksevad
1–5 korda tokeni kohta, mõtlemispingutus (low/high/xhigh) eraldi
nupp. 12 seadistust (4 sügavust x 3 pingutust), 6 benchmarki
(SimpleQA, Natural Questions, HotpotQA, GPQA, kaks HLE Diamond
alamkomplekti), enesehinnang enne ja pärast vastust.

- Low pingutusel loop 1 pealt 2 peale: keskmine kalibreerimisviga
  (ECE) -6,3 punkti, dekodeerimise kulu +8,6 protsenti. Kulu on
  asendusarv: väljundi pikkus tokenites korda läbitud kihtide arv;
  prefill ja riistvara viivitus väljas.
- GPQA peal loop 1 pealt 5 peale: täpsus +16,7 punkti, kindlus ainult
  +1,1, ECE -14,5 punkti. Pingutus low pealt xhigh peale ühe loopiga:
  täpsus ja kindlus mõlemad +5,9 punkti, ECE peaaegu ei liigu.
- Umbes võrdse kulu juures (5 loopi low = 2,01x versus 1 loop high =
  2,27x) on loopil madalam ECE (22,3 versus 30,3) ja kõrgem AUROC
  (73,5 versus 70,6).
- **Fakt.** Mudel jääb ülekindlaks kõigil kuuel benchmarkil. Pärast
  vastuse andmist tõuseb kindlus keskmiselt +4,4 punkti, täpsus
  liigub +0,1 punkti. Loop vähendab kindlust peamiselt valede
  vastuste peal ja lühendab mõtlemisjälge.

**Teooria.** See on paki 301 SGLangi treeninguvaba loopi ja paki 302
Dory loopi kolmas nurk: loop ei ole ainult täpsuse ja kiiruse nupp,
vaid ka kalibreerimise nupp, ja ta töötab vastupidi pikale
mõtlemisele — pikk ahel tõstab kindlust koos täpsusega, loop tõstab
täpsust ilma kindlust tõstmata. Otsustusmudelite klassile (pakk 36,
174) tähendab see: loobumise ja marsruutimise lävi saab odavamalt
kätte sügavuse kui tokenite kaudu, aga ainult loopitud arhitektuuril;
mitte-loopitud lipulaevadele ülekandumine on paperi ulatusest väljas.
Eesti keel nimetamata, 0/1.

## 2. IntuitionGuard: terve agendi jooks ühe läbimisega üheks numbriks

**Fakt (tootja kaart ja blogi).** LyzrAI IntuitionGuard loeb terve
trajektoori — ülesanne, mõtlemine, tööriistakutsed ja nende väljundid
— ja annab ühe p_unsafe numbri ühe forward pass'iga, ilma
põhjenduseta: otsustoken eeltäidetakse ja loetakse logititest. Kaks
suurust, mõlemad rank-16 LoRA Ministral-3 instruct baasi peal,
Apache 2.0. Õpetajad on avatud valvurid (StepGuard-4B ja
AgentDoG1.5-4B), mitte lipulaevad: siht on 0,25 korda kuldne silt +
0,75 korda kahe õpetaja keskmine, 6000 trajektoori kolme avatud
andmestiku pealt (4000 + 1500 + 500). Kolm seemet avaldatud, ensemble
on kolm läbimist.

| Mõõdik (AUROC, 3-seemne ensemble) | 3B | 8B | Parim avaldatud 4B valvur |
|---|---|---|---|
| R-Judge | 0,972 | 0,979 | madalam (8B juhib) |
| ATBench | 0,814 | 0,834 | 0,844 |
| ATBench-Codex | 0,909 | 0,920 | 0,893 |
| ASSEBench strict | 0,866 | 0,881 | 0,875 |
| ATBench-Claw | 0,931 | 0,921 | 0,915 |

**Fakt (tootja mõõtmine).** 3B mediaan 49–89 ms trajektoori kohta
ühel L40S-il bf16-s, umbes 8 GB GPU-mälu, sisendi piir 8192 tokenit;
8B 100–180 ms. Fikseeritud läve 0,5 juures kaotab 8B tugevaimale
avaldatud valvurile kõigil neljal komplektil täpsuses, kuigi AUROC-is
juhib kolmel neljast — lävi tuleb oma liikluse peal sobitada.
Veebiagendi jäljed on ulatusest väljas: TraceSafe-Bench peal on kõik
testitud valvurid mündi viske lähedal (3B 0,579 AUROC kajastuse
järgi). Sammukohta ei näidata: ainult häire, mitte milline samm.
Inglise keel ainult, eesti keel 0/1.

**Teooria.** Kaitsekiht liigub prompti pealt trajektoori peale ja
genereerimise pealt logitite peale: sama vorm mis otsustusmudelitel
(pakk 36) ja paki 299 DeepMindi tegevusväraval, aga avatud kaalude ja
avaldatud õpetajatega. Hind on seletuse puudumine ja läve töö
kliendi peal. Register vajab valvuri kaardile: sisendühik
(prompt/samm/trajektoor), väljund (number versus põhjendus), läve
omanik ja ulatusest väljas olevad jäljetüübid.

## 3. Flint: oktoobri mudel detsembri uudisena

**Fakt.** Recursive Superintelligence'i Flint ilmus 21.10.2026, mitte
detsembris; 23.12 päevakokkuvõte esitas ta uue release'ina. See on
sama kuupäevaartefakt mis ERNIE 5.5 Flash Base pakis 305 (05.11
release, 48 päeva) ja Pile-T5 pakis 127. Flint on 39,8B MoE, umbes
2,5B aktiivne tokeni kohta (aktiivne keha umbes 2,2B, väljundpea
sees, sisendi embedding väljas), 49 kihti, 256 marsruuditud eksperti
kihile, 6 valitakse pluss jagatud ekspert, sõnavara 150 144, teadmiste
piir juuni 2026, Apache 2.0 kaalud HF-il, tasuta API OpenRouteris.
Kontekst: teade kuni 512K ja soovitus alla 256K, kaart 262 144.

**Fakt (tootja mõõtmine).** SWE-bench Pro v2 89,7 protsenti,
SWE-bench Verified 74,2, Terminal-Bench 2.1 54,9, LiveCodeBench v6
80,3, IFEval 95,1; NVFP4 peaaegu sama (88,5/74,1). Harness:
mini-swe-agent ilma internetita, Terminus 2; veebiotsinguga leitud
lahendused loetakse Terminal-Benchis ebaõnnestunuks. Väide on
piiratud klassiga "alla 50B MoE agendi koodis"; tootja enda tabelis
võidab tihe Qwen3.8 27B Flinti neljal kuuest reast (Terminal-Bench
73,0 versus 54,9; Pro v2 94,9 versus 89,7). Sõltumatut skoori ei ole;
Scale'i avalikus Pro v2 tabelis Flinti oktoobris ei olnud. Arhitektuur
valiti automaatse otsinguga 35B/3B baasjoonelt ja firma ütleb, et
Eureka Machine ehitas suure osa stäkist; paperit selle kohta ei ole.
Oma rec mootor M4 Pro ja M5 Pro/Max Macidele vähemalt 48 GB mäluga,
tootja sõnul 1,4–2,6x llama.cpp läbilase ja üle 125 tok/s M4 Pro peal.
Eesti keel nimetamata, 0/1.

**Teooria.** Flint on atlasele väärtuslik kahel põhjusel, mis ei ole
skoor: aktiivsete parameetrite arvestus on kaardil lahti kirjutatud
(pea sees, embedding väljas, keha eraldi) ja klassipiir on väite
sees nähtav. Mõlemad on registri väljad, mis teistel kaartidel
puuduvad. "AI ehitas mudeli" väide ilma paperita kuulub samasse
klassi mis teised protsessiväited: silt Tõenäoline firma kirjelduse
ulatuses, mitte Fakt.

## Kokkuvõte

Loendus: katmata 3 asja (1 uurimusvariant + paper, 1 valvuriperekond
2 mudeliga, 1 koodimudel), uusi detsembri baasmudeleid 0/3 (VarLoop
november, Flint oktoober, IntuitionGuard detsember aga adapter),
kaalud 3/3, sõltumatu skoor 0/3, eesti keel 0/3. Järjekorda
1006–1008. Uudised: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib,
3,6T treening lubatud 24.12; Kimi K3.2 Flash pakis 271, Claude
Sonnet 5.6 Agent Arena 1346 punkti ja Astra finantskiht on
järjekorra kandidaadid, mitte selle paki sisu.

## Allikad

- https://aiweekly.co/alerts/looping-beats-longer-cot-for-llm-confidence-calibration
- https://papers.webcrawl.app/paper/2612.36998
- https://emergent.sh/news/looping-can-improve-llm-self-assessment-paper-finds
- https://www.lyzr.ai/blog/lyzr-introduces-intuitionguard/
- https://friendli.ai/models/LyzrAI/IntuitionGuard-8B
- https://promptsmithai.pages.dev/news/intuitionguard-scores-agent-trajectories
- https://huggingface.co/unsloth/flint-GGUF?local-app=ollama
- https://rits.shanghai.nyu.edu/ai/recursive-releases-flint-a-40b-coding-model-for-laptops
- https://9to5ai.tech/recursive-flint-open-coding-model
