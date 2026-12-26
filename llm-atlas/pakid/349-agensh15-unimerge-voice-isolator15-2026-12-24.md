# Pakk 349 — Agensh 1.5, UniMerge 16-in-1, Voice Isolator v1.5

Kuupäev: 2026-12-24 16:57 EET run. Teema: järjekorra ülemine 13
(uued huvitava omadusega mudelid viimase aja uudistest).
Kolm katmata rida 15.–23.12 uudistest. Sildid: Fakt / Tõenäoline /
Teooria. Arvud koos loendusmeetodiga; tootja mõõtmine on tootja oma.

## 1. Agensh 1.5 (Microsoft Research): juhita agentide organisatsioon

| Väli | Sisu |
|---|---|
| Nimi | Agensh 1.5, mitme agendi harness, mitte mudel |
| Firma / riik | Microsoft Research & Code\|AI, USA |
| Release | 15.12.2026 (repo teade), paper arXiv:2612.26966 16.12; uudistesse jõudis 24.12 |
| Tüüp | harness olemasolevate mudelite peal: Copilot, Codex, Claude Code, Pi |
| Arhitektuur | keskne orkestreerija puudub; Gitea tööruum, Mattermost sõnumid, ühine kontekstilaud (DeLM kohandus) |
| Juurdepääs | kood MIT, GitHub microsoft/Agensh; mudelid API kaudu, hind mudeli oma |
| Äpid | pika horisondi koodiülesanded; reprodutseerimisjuhend ProgramBench ja DeepSWE katsetele |
| Staatus | elus; eelkäija Agensh 1.0 oktoobrist 2026, kuni 1024 agenti |

**Fakt:** kaks muutust 1.0 vastu. Esiteks elutsükkel: agent otsustab
ise, millal töö on valmis, commitib, avaldab leiud ühisesse
konteksti ja lahkub (`retire`); värske kontekstiga agent võtab koha
üle, korraga töötavate agentide arv jääb samaks. Põhjus tootja
sõnul: püsivad agendid jäävad oma esimese valiku külge kinni ja
teevad väikeseid parandusi, kriitilisem töö mujal jääb tegemata.
Teiseks ettepanekud: agent võib avaldada SUGGESTION kirje teise
agendi ala kohta koos tõendiga; omanik kas võtab omaks või vastab
põhjusega. Iga ettepanek lõpeb kas muudatuse või põhjendatud
vastusega, vaikset kukkumist ei ole.

**Fakt:** mõõtmine tootja paperis. Viis raskeimat ProgramBench
ülesannet (FFmpeg, gromacs, pandoc, PHP-src, ctags), Claude
Opus 5.5 ja GPT 6.1 Sol, iga jooks sama 96 agent-tundi: 1 agent
96 h või 16 agenti 6 h. Claude'i harul lõpetas 16 agendi tiim
75,7 protsendi testiläbimisega 2140 USD ülesande kohta, 1.0
versioon 75,0 protsenti ja 2542 USD; arvutusena +0,7 punkti ja
-15,8 protsenti kulu. DeepSWE 20 raskeimal ülesandel, 1,5 h
fikseeritud aeg, 3 seemne keskmine: 8 agentiga 43,3 versus 1.0
33,3 protsenti, arvutusena +10,0 punkti ehk 1,30 korda. Paper ei
anna ProgramBenchi seemnete arvu ega tokenihinna alust.

**Teooria:** skaleeritav ühik ei ole agentide arv ise, vaid
sõltumatute värskete kontekstide arv. Üks agent 96 tundi elab ühes
trajektooris ja tema kontekst täitub omaenda varasema tööga;
tiim ostab sama agent-tundide eelarvega 16 lühikest konteksti ja
1.5 lahkumismehhanism hoiab kontekstid lühikesena ka jooksu sees.
Register vajab harnessikaardile välja: konteksti eluiga (püsiv /
agent otsustab / harness sunnib) ja koordineerimise liik (keskne /
laud / ettepanekud vastusekohustusega). Eesti keel: ülesanded on
kood, eesti käsk katsetamata; järjekorda 1135.
Allikad: https://arxiv.org/html/2612.26966 ja
https://github.com/microsoft/Agensh ja
https://www.marktechpost.com/2026/12/24/microsoft-agensh-1-5-multi-agent-harness/

## 2. UniMerge Qwen3.5 DomainMix-16in1 (inclusionAI): 16 spetsialisti ühes checkpointis

| Väli | Sisu |
|---|---|
| Nimi | Uni-Merge-Qwen3.5-9B-DomainMix-16in1, perekond 9B/4B/2B x General-10in1 ja DomainMix-16in1, kokku 6 repot |
| Firma / riik | inclusionAI (Ant Group), Hiina |
| Release | 23.12.2026 HF-il; toolkit repo loodud 22.12 |
| Tüüp | merge, treeninguta; baas Qwen/Qwen3.5-9B, BF16 checkpoint |
| Arhitektuur | 16 sama baasi pealt fine-tune'itud spetsialisti: 5 üldist LLM + 5 üldist MLLM + 3 vertikaalset LLM + 3 vertikaalset MLLM; meetod CalibFlow (lambda_gen=1.0, 2-Pass), 4B peal CADS-Flow, 2B peal ModuleFit |
| Parameetrid | 9B klass (9,65B kolmanda osapoole loenduses), kontekst kaardil nimetamata |
| Juurdepääs | kaalud väljas; 9B ja 2B Apache 2.0, sees McGill-NLP AfriqueQwen CC-BY-4.0 osa; toolkit Apache 2.0 |
| Äpid | üks checkpoint 16 eraldi fine-tune'i serveerimise asemel: kood, matemaatika, GUI, OCR, meditsiin, e-kaubandus, tõlge, Aafrika keeled |
| Staatus | elus, värske; sõltumatu skoor puudub |

**Fakt:** tootja kaardi arvud. Üldise võime säilimine Common-8
komplektil 101,15 protsenti: keskmine 74,50 baasil pealt 75,14
peale, +0,64 punkti. Spetsialistide neelamine kokku 99,33
protsenti, kvadranditi 98,76–100,19. 16K mõtlemise kolme testi
keskmine (GPQA-Diamond, MATH-500, LiveCodeBench) 46,05 pealt
59,63 peale, +13,58 punkti. Kaks rida lähevad alla: IFEval 82,62
pealt 79,67 peale (-2,95) ja MedQA 85,15 pealt 81,54 peale
(-3,61). Kaart ütleb ise, et 16 spetsialistist 14 hinnati
Common-8 peal kohapeal; AfriqueQwen ja WeMM-Ecom-9B olid seal
hindamata.

**Fakt:** võrdlus sama pere General-10in1 versiooniga: 16K
keskmine 69,73 DomainMixi 59,63 vastu, arvutusena -10,10 punkti.
Aga kaks asja muutusid korraga: kuus lisaspetsialisti ja meetod
(CADS-Flow versus CalibFlow), seega tabel ei eralda, kui palju
kaotusest on domeenide hind ja kui palju meetodi hind.

**Teooria:** merge'i hind ei ole ühtlane: üldine keskmine ja
spetsialistide neelamine püsivad, aga käskude järgimine ja
meditsiiniline faktiküsimus maksavad. See on sama muster mis
paki 46 merge registris: soup säilitab keskmise, ohver on
konkreetne rida. Register vajab merge kaardile välja: millised
read läksid baasi vastu alla, mitte ainult säilimisprotsent.
Eesti keel: kaart eesti keelt ei nimeta, Aafrika keelte
spetsialist sees; järjekorda 1136.
Allikad: https://huggingface.co/inclusionAI/Uni-Merge-Qwen3.5-9B-DomainMix-16in1
ja https://tpsreport.news/news/unimerge-qwen3-5-9b-4b-2b-domainmix-16in1
ja https://www.vibeleaderboard.ai/intel/8b0f288b-bb41-4d6f-9c24-fb9ef0d9732b

## 3. Inworld Voice Isolator v1.5: poliitika ühe checkpointi sees

| Väli | Sisu |
|---|---|
| Nimi | voice-isolator-v1.5 (offline) + voice-isolator-v1-realtime (muutmata) |
| Firma / riik | Inworld AI, USA |
| Release | 22.12.2026, pakett inworld-voice-isolation 1.5.0 |
| Tüüp | audio-to-audio eraldus 48 kHz, mitte keelemudel; kõne kõrvalkiht |
| Arhitektuur | band-split dual-path STFT peal, 46 riba, 7 blokki: 4 aja/sageduse attention + 3 Mamba; kõnevõrk 64,0M, vokaalharu 66,8M väravaga, kokku 130,9M; realtime 58,2M kausaalne |
| Kontekst | offline 8 s kõne / 12 s vokaal aknad 2 s kattuvusega; realtime look-ahead 0/20/40 ms, algoritmiline viivitus 63 ms 20 ms juures |
| Juurdepääs | kood ja kaalud Apache 2.0, pip pakett, kaalud laetakse ja kontrollitakse esimesel kasutusel |
| Äpid | salvestuste puhastus, intervjuud, laulu vokaali eraldus, ASR eelkiht, treeningandmete korrastus |
| Staatus | elus; v1 offline jääb nimega laetavaks, realtime sama mis v1-s |

**Fakt:** huvitav omadus on poliitikaknupp ühe checkpointi sees:
`foreground` hoiab põhikõneleja, `both` kõik kõnelejad, `vocals`
laulu vokaali stereos koos hinnatud saatega. Kõnepoliitikad
jooksutavad ainult 64,0M kõnevõrku õpitud poliitikasisendiga;
66,8M vokaalharu, arvutusena 51,0 protsenti checkpointist,
jäetakse kõne puhul vahele. Offline v1.5 hoiab ruumi loomuliku
kaja, v1 vähendas seda; realtime eemaldab hilise ruumisaba
endiselt. Treening umbes 10 000 tundi unikaalset heli, eesmärk
tootja sõnul: tagasta hääl nagu salvestatud, leiuta midagi juurde
mitte. Piirid kaardil: valju trummi all vokaal kaotab heledust,
pikk töödeldud noot võib ära kukkuda, kadunud kõrgeid sagedusi
ei taastata.

**Fakt:** mõõdupuu VIBE on tootja oma ja hindamiskomplekti ei
jagata; kaart ütleb selle otse välja. Kaks edetabelit:
mürasummutus ja taastamine, eraldusjoon 10 dB energia ribast
väljas. Skoore tekstis ei ole, need on graafikul.

**Teooria:** üks checkpoint kolme poliitikaga on sama liikumine
mis otsustusmudelite ja kaitsekihtide juures: valik, mida mudel
hoiab, liigub eraldi mudelitest ühe mudeli sisendiks. Hind on
see, et pool checkpointist seisab kõne puhul jõude; kasu on üks
fail ja üks litsents kolme asemel. Eesti keel: keelte nimekirja
kaardil ei ole, treening "paljudes keeltes"; eesti katse paki 63
protokolli eelkihina järjekorda 1137.
Allikad: https://huggingface.co/inworld/voice-isolator/blob/main/README.md
ja https://newreleases.io/project/github/inworld-ai/voice-isolator/release/v1.5.0
ja https://artrealmai.com/article/inworld-voice-isolator-v1-5-48khz-audio-separation

## Kokkuvõte loendusega

Loendusmeetod: kolm katmata rida 15.–23.12 uudistest, igaüks
algallika või tootja kaardi pealt. Uut baasmudelit 0/3 (harness,
merge, helieraldus), kaalud väljas 2/3 (UniMerge, Voice Isolator;
Agensh kood MIT, mudelid API), sõltumatu skoor 0/3, eesti keel
nimetatud 0/3. Ühine joon: väärtus liigub kaaludelt ümber —
konteksti elueale, merge'i ohverreale, poliitikaknupule.
Järjekorda 1135–1137. Uudised: Grok 4.8 ikka ilmumata, 3,6T
treening kinnituseta.
