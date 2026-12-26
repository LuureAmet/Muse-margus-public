# Pakk 266 — edama-petit-0.1 ja Self-WSP enesemuutmine

Valmis 2026-12-22 02:42 EET run. Uudiste kontroll: 21.–22.12 lipulaevad
(GPT-Ada, Claude 5.6, GPT-6.2 Cyber, Voxtral 3.1) on pakkides 253–264.
Katmata jäid kaks asja: Jaapani väiketiimi nullist treenitud mudel
edama-petit-0.1 (kaalud 16.12, tulemuste teade 21.12) ja novembri
Self-WSP paper, mis detsembri uudistes uuesti ringles — mudel muudab
oma kaale ilma gradiendita. Grok 4.8 ikka ilmumata.

## 1. edama-petit-0.1-31b-a3b kaart

| Väli | Väärtus |
|---|---|
| Nimi | edama-petit-0.1-31b-a3b (research preview) |
| Firma/labor | Third Intelligence, Jaapan; kolm inimest: Kan Hatakeyama, Holy-fox, Atsushi Saito |
| Release | kaalud HF-il 16.12.2026, tulemuste teade 21.12.2026 |
| Tüüp | reasoning keelemudel, tekst ainult |
| Arhitektuur | hübriid Mamba-2 + attention + MoE, NVIDIA Nemotron 3 Nano disaini peal (`NemotronHForCausalLM`); 52 kihti = 23 Mamba-2 + 23 MoE + 6 attention; 128 marsruuditud eksperti + 1 jagatud, 6 aktiivset tokeni kohta |
| Parameetrid | 31,2B kokku, umbes 3,2B aktiivne (arvutusena 10,3 protsenti) |
| Kontekst | soovitus 64K; config 262 144, kvaliteet kontrollitud ainult umbes 64K-ni |
| Tokenizer | CyberAgent CALM3-22B tokenizeri peal, sõnavara 65 280 |
| Treeningandmed | nullist, peamiselt avalikud jaapani ja inglise korpused, Jaapani seaduse järgi valitud; tokenite arv ja compute kaardil avaldamata |
| Juurdepääs/litsents | kaalud avatud, Apache 2.0; BF16 umbes 62 GB, FP8 32,6 GB, ametlik GGUF Q4_0 17,8 GB |
| Äpid/kasutused | vLLM ja llama.cpp serveerimine; tootmiskasutuseks valideerimata, tootja hoiatus kaardil |
| Huvitav omadus | kolm inimest, 84 päeva projekt, nullist ilma välismaiste kaaludeta; jaapani kultuuriteadmises võidab kõiki võrdlusmudeleid |
| Päritolu | arhitektuur ja tokenizer laenatud, kaalud oma; välismaist checkpointi ei päri |
| Staatus | elus, research preview |
| Eesti keel | nimetamata; keeled peamiselt jaapani ja inglise, muu optimeerimata |
| Silt | Fakt (tootja kaart), skoorid tootja mõõtmisel |

**Fakt:** projekt kestis 84 päeva: disain teisel päeval, eeltreening
kolmandal, RL 03.12, release-checkpoint salvestatud 11.12. See on
teisejärgulise kajastuse ajajoon tootja teate pealt; kaart ise
kestust ei nimeta.

**Fakt:** hindamine on tootja oma harness (lighteval peal), kõik
võrdlusmudelid jooksutatud samas harnessis sama mõtlemiseelarvega
(32 768 + 4096 tokenit). Võrdluses 19 mudelit. TrueSkill koondrida:
edama 27,1, koht 8/19; eespool gemma-4-31B-it ja Muse-Glimmer-30B
(mõlemad 30,8), Qwen3.6-27B 30,6. Jaapanis arendatud mudelitest
(LLM-jp, Sarashina, PLaMo, edama) on edama koondreas kõrgeim:
järgmine sarashina3.2-mini-thinking 25,1.

**Fakt:** jaapani teadmise read on mudeli tugevaim koht ja vahe on
suur. JamC-QA v1 81,5 — järgmine sarashina3.2-mini 69,8, arvutusena
+11,7 punkti; sama arhitektuuri Nemotron-3-Nano-30B-A3B 37,1,
arvutusena +44,4 punkti. JCulture 59,5 järgmise 51,5 vastu.
MMLU-ProX jaapani 79,6 on jaapanlaste seas parim, aga Qwen3.6-27B
83,1 ees.

**Fakt:** nõrgad kohad on kaardil ausalt kirjas. SWE-bench Live 7,5
protsenti (281 ülesannet) Verified 47,1 vastu — arvutusena 39,6
punkti vahet vana ja värske komplekti vahel. BFCL v4 osaline
29,9 võimalikust 60-st (arvutusena 49,8 protsenti maksimumist);
lihtsas funktsioonikutses 320/400 ei andnud parsitud kutset.
Mõtlemine võib raskel ülesandel mitte lõppeda, nulltokenid ja
kordus; soovitus on eelarve sundlõpetusega. Keele ja murde segunemine
vestluses.

**Tõenäoline:** jaapani kultuurivahe tuleb andmesegust, mitte
arhitektuurist: sama NemotronH kere inglise-keskse treeninguga
(Nemotron Nano) jääb JamC-QA-s 44,4 punkti maha, samas kui üldread
(MMLU 87,8 vs 85,7) on lähedal. Kolme inimese 84 päeva nullist
mudel jõuab seega kultuurikihis riiklikest ja suurtest
jaapani programmidest ette, üldvõimekuses jääb tihedate 27–31B
mudelite taha.

**Fakt:** kontrast pakiga 161: Noetra FRONTia paar (110B + 226B-A20B)
on Jaapani riiklik tee kaaludega ainult Jaapani organisatsioonidele
mitteäriliseks taotluse järel. edama on vastupidine tee: väiketiim,
Apache 2.0 kõigile, kaalud kohe väljas koos kvantvariantidega.
Kajastus väidab umbes 1/48 Noetra compute'ist kõrgema skooriga
Noetra avaldatud mõõdikutel — see on teisejärguline väide,
compute arve kaardil ei ole, kontrollimata.

## 2. Self-WSP: mudel kirjutab oma kaalud ümber

Paper "Language Models Can Rewrite Their Own Weights" (Fan jt,
UIUC/CMU/Rutgers/Princeton/Stanford/Yale), arXiv 2611.21885,
19.11.2026; detsembri uudistes uuesti esile. Atlasesse varem
jõudmata.

| Väli | Väärtus |
|---|---|
| Mudel | avatud 27B (Qwen3.5-27B teisejärgulise kokkuvõtte järgi; paper ütleb avatud 27B, perekond 2B/4B/9B/27B) |
| Seadistus | mudel saab oma kaalud, hinnatud vastused ja Pythoni sessiooni; gradiendid ja optimeerijad blokeeritud; iga muudetud väärtus kirjutatud mudeli enda arutluse pealt |
| Eelarve | kuni 20 forward-läbimist ja 200 koodijooksu sessioonis (teisejärguline kokkuvõte) |
| Tulemus | parim edit 57,2 → 63,8 protsenti 490 nägemata ülesandel, 8 vastust igaühel, paaristest ette fikseeritud, p alla 10^-5 |
| Sessioonid | 8 sessiooni, 5 tagasivõtmist, 3 editit vastu võetud; kasutuses mudel ainult paranes |
| Parandus | üks kaalublokk mürana üle kirjutatud koopia: mudel leidis rikke, parandas oma väärtustega originaali lugemata; pilditestidel 83 protsenti baasmudeli täpsusest, ScreenSpot-v2 0 → 89 baasi 93 vastu |
| Skaala | 2B ei teinud editit, 4B ja 9B lõhkusid end, ainult 27B parandas end |
| Juurdepääs | paper avatud; edititud checkpointi release'i ei nimetata |
| Eesti keel | nimetamata, ülesanded matemaatika inglise keeles |
| Silt | Fakt (autorite mõõtmine), sõltumatu kordus puudub |

**Fakt:** diagnoos oli ootamatu: mudeli peamine viga ei olnud vale
vastus, vaid lõpetamata jätmine — vastused jooksid tokenipiirini.
Tüüpiline edit: loe peidetud olekuid lõppenud ja üle jooksnud
vastuste peal, võta keskmiste vahe suunana, nõrgenda seda suunda
kihi väljundmaatriksites. Parim edit oli veel lihtsam: +0,5
ajataseme nihkele kõigis 48 lineaarse attentioni kihis
(teisejärguline kokkuvõte).

**Fakt:** kasu elab kaaludes: edititud mudel ei vaja uut prompti,
harnessit ega lisakulu vastuse kohta. Sessioon jooksis autorite
sõnul mõne tunniga ühe GPU peal. See eristab enesemuutmist nii
test-time scalingust (maksab iga vastuse peal) kui treeningust
(gradiendid, pipeline).

**Teooria:** enesemuutmine on võimalik ainult avatud kaaludega.
Kinnise API mudel ei saa oma kaale lugeda ega kirjutada, seega
jaguneb detsembri kaart kaheks: mudelid, keda omanik saab ise
parandada, ja mudelid, keda parandab ainult labor. Register vajab
välja "kes tohib kaale muuta" (labor / omanik / mudel ise) koos
editi tõendiga (sessioonide arv, tagasivõtmiste arv, nägemata
komplekti vahe). Sama küsimus teises vormis pakkides 226
(agent muudab kaale) ja 246 (EIM1 tütarmudel).

## 3. Loendus

Loendusmeetod: 2 katmata asja sellest runist (1 mudelirelease,
1 paper). Kaalud 1/2 (edama Apache 2.0; Self-WSP edititud
checkpoint release'ita). Sõltumatu skoor 0/2 — mõlemad autorite
mõõtmisel, edama puhul küll kõik võrdlusmudelid samas harnessis.
Eesti keel 0/2. Uudised: uut katmata lipulaeva 22.12 hommikul
ei ilmunud, Grok 4.8 ikka ilmumata.

## Allikad

- edama-petit kaart: https://huggingface.co/third-intelligence/edama-petit-0.1-31b-a3b
- edama FP8 kaart: https://huggingface.co/third-intelligence/edama-petit-0.1-31b-a3b-fp8
- edama kajastus: https://latent.tokyo/en/articles/2026-12-21-edama-petit
- edama kajastus: https://ifai.io/en/news/third-intelligence-releases-edama-petit-llm
- Self-WSP paper: https://arxiv.org/html/2611.21885
- Self-WSP kokkuvõte: https://medium.com/@ai4medical/can-a-language-model-rewrite-its-own-weights-and-actually-get-better-115cfceb3cd6
