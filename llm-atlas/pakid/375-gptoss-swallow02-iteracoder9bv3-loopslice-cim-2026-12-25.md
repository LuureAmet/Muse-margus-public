# Pakk 375 — GPT-OSS Swallow v0.2, IteraCoder-9B-v3, LoopSlice-CIM

Valmis 2026-12-25 12:27 EET. Järjekorra ülemine teema 13 (uued
mudelid uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata,
1,8T looped beeta pärast jõule (pakk 362 seis püsib, 25.12
kajastus kordab 24.12 otsust); Dory2.0 (pakk 302), MOBIUS-1
(pakk 342), Hy4.1 flash (pakid 336, 372), LLM-jp-4.2 (pakk 369)
ja Slashy/EcoGPT (pakk 206) on atlases kaetud. Katmata kolm:
Jaapani GPT-OSS Swallow v0.2 (24.12), IteraCompute
IteraCoder-9B-v3 (24.12) ja LoopSlice-CIM (arXiv 2612.38614,
23.12). Ühine joon: olemasoleva taaskasutus kolmel tasandil —
Swallow treenib võõra baasi oma keele peale, IteraCoder
distsiplineerib võõra baasi mõtlemise pikkust ja LoopSlice
kasutab sama kaalu korduvat läbimist riistvaras ära. Eesti keel
0/3 nimetamata.

## 1. GPT-OSS Swallow 20B v0.2 — võõras baas, oma keel, agent peale

| Väljad | Väärtus |
|---|---|
| Mudel | GPT-OSS Swallow 20B v0.2, kolm checkpointi: CPT, SFT v0.2.1, RL v0.2 |
| Tegija/riik | Institute of Science Tokyo Okazaki ja Yokota laborid + AIST, Jaapan |
| Release | 24.12.2026 (v0.1 20.02.2026, MXFP4 28.05.2026) |
| Baas | OpenAI gpt-oss-20b, MoE, umbes 21B kokku / 3,6B aktiivne |
| Kontekst | 131 072 tokenit, v0.1 vastu arvutusena 2,0 korda (64K pealt) |
| Juurdepääs | kaalud väljas, Apache 2.0; reasoning effort soovitus medium |
| Eesti keel | nimetamata; jaapani + inglise |

**Fakt (tootja leht):** v0.2 lisab tööriistakasutuse ja
agendivõime, kahekordistab konteksti 64K pealt 128K peale ja
parandab tootja sõnul tõlget, STEM-i ja juhise järgimist. RL
v0.2 võidab baasi gpt-oss-20b kõigil seitsmel agendiülesandel
(jaapani ja inglise) ning suuremat Nemotron-3.5-Lightning-30B-A3B
jaapani küsimus-vastuses ja klienditeeninduses. Kajastuse
arvud Swallow edetabelilt: jaapani agendi keskmine 0,771 baasi
0,712 vastu (arvutusena +5,9 punkti), inglise 0,555 baasi
0,479 vastu (arvutusena +7,6 punkti); jaapani otsingu-QA 0,942
baasi 0,897 vastu, J-tau klienditeenindus 0,599 baasi 0,528
vastu. Skoorid on tegija enda mõõdupuu (Inspect Swallow,
Swallow LLM Leaderboard v2); sõltumatu rida on LLM-jp tabeli
üldskoor 71,8 ümardatuna, teise labori komplekt.

**Fakt (retsept):** kolm astet CPT, SFT, RL, kõik kolm
checkpointi avaldatud eraldi. CPT korpus 400B tokenit,
peaaegu pool Swallow Corpus v3.2 (jaapani veeb Common Crawlist
märtsini 2025, kvaliteedifilter destilleeritud GPT-OSS
Safeguard 120B pealt), lisaks jaapani QA süntees, paralleel-
korpused tõlkele, SwallowMath-v2 ja SwallowCode-v2 ning
post-treeningu andmed juba CPT sisse segatud. Kuna gpt-oss-il
puhast base checkpointi ei ole, treenitakse jätkuvalt juba
post-treenitud mudeli peale — tootja ütleb selle ise välja.
FP8 per-block scaling annab tootja mõõtmisel 20 protsenti
kiirust Hopperil. Apache 2.0 hoitakse andmete ümber-
ehitamisega: litsentsipuhtus on retsepti osa, mitte silt
lõpus.

**Fakt (tokenizeri hind):** sõltumatu loendus fikseeritud
jaapani tekstil annab 795 tokenit 1000 jaapani märgi kohta,
arvutusena 1,45 korda sama sisu inglise keeles, ja umbes 16
protsenti rohkem tokeneid kui Qwen3 tokenizer samal tekstil.
Konteksti kahekordistamine kompenseerib seega osaliselt
tokenizeri maksu, mida baasiga kaasa tuli ja mida CPT ei
vaheta. Eesti keele kohta sama loendus puudub; meetod on
ülekantav (pakk 38, 54).

**Tõenäoline:** Swallow on suveräänsuse odavaim vorm atlase
registris: oma baasi ei treenita, võõras Apache baas
kohandatakse 400B tokeniga ja kõik vaheastmed avaldatakse,
nii et järgmine keel saab sama retsepti korrata. Piir on
tootja enda hoiatus kaardil: tööriistakasutuse praktiline
kasulikkus on veel piiratud ja reasoning efforti muutmist
mudelile õpetatud ei ole, medium on ainus toetatud asend.

## 2. IteraCoder-9B-v3 — distsipliin mõõdetuna 36 ülesandel, baas liigub

| Väljad | Väärtus |
|---|---|
| Mudel | IteraCoder-9B-v3, IteraCompute, 24.12.2026 |
| Baas | Qwen/Qwen3.5-9B, Apache 2.0; nägemisencoder ja MTP pea säilitatud |
| Tüüp | koodi ja tööriistakasutuse fine-tune, adaptiivne mõtlemine |
| Juurdepääs | kaalud väljas BF16, NVFP4/MXFP4 ja GGUF (Q4_K_M 5,43 GiB) |
| Litsents | Apache 2.0 kaardil |
| Eesti keel | nimetamata |

**Fakt (tootja kaart):** oma 36 ülesande deterministlikul
komplektil (12 tööriista, 12 Python/SWE, 12 matemaatikat,
treeningust eraldatud väide) tõuseb Pass@1 baasi 41,7
protsendilt 72,2 protsendile, arvutusena 15/36 pealt 26/36
peale ehk +30,6 punkti; tööriistakasutus püsib 100 protsenti
mõlemal, SWE 16,7 pealt 58,3 peale, matemaatika 8,3 pealt
58,3 peale. Mõtlemistokenid langevad keskmiselt 359,8 pealt
228,7 peale (arvutusena -36,5 protsenti), kiirel astmel
289,1 pealt 124,0 peale (-57,1 protsenti), seinakell 31,03 s
pealt 24,71 s peale (1,26 korda). Retsept GGUF kaardilt:
õpetaja destillatsioon, kerge ORPO ja 96 ülesande KL-RLVR.

**Fakt (versioonide vastuolu):** sama tootja v2 kaart väidab
samal 36 ülesande komplektil 91,7 protsenti (arvutusena
33/36) baasi 52,8 protsendi (19/36) vastu ja 1,72 korda
kiirust. v3 on seega oma eelkäijast 19,5 punkti madalam ja
ka baasi skoor liikus 52,8 pealt 41,7 peale, kuigi baas on
mõlemal Qwen3.5-9B. Järeldus registrile: komplekt, seaded või
baasi checkpoint ei ole versioonide vahel samad, kuigi nimi
IteraCoder-36 on sama; versiooninumber ei ole siin
paranemise tõend. 36 ülesande juures on ühe ülesande hind
arvutusena 2,8 punkti, nii et väikesed vahed on müra, aga
19,5 punkti on seitse ülesannet.

**Tõenäoline:** kasu on päris suund (mõtlemise pikkuse
distsipliin lihtsal ülesandel, pakid 41, 158, 163), aga
suurus on mõõtmata väljaspool tootja komplekti: avalikku
SWE-bench ega Terminal-Bench rida kaardil ei ole ja
sõltumatu kordus puudub. Pere ulatub 0,8B pealt 35B-A3B
peale ja kvantide kataloog on 127 repo väide; loendusmeetod
on tootja enda kollektsioon, mitte sõltumatu register.

## 3. LoopSlice-CIM — loopi riistvara: sama kaal, odavam teine läbimine

| Väljad | Väärtus |
|---|---|
| Töö | LoopSlice-CIM, Junyi Chen, arXiv:2612.38614, 23.12.2026 |
| Tüüp | compute-in-memory arhitektuur looped LLM-idele, simulatsioon |
| Mudelid | Huginn-3.5B (32 loopi), Ouro, ARLoop, Huginn-M |
| Kaalud/kood | ei ole; paper üksi |
| Eesti keel | nimetamata |

**Fakt (kokkuvõte):** looped mudelid kasutavad üht jagatud
plokki 3–32 korda tokeni kohta. Serva SRAM-CIM kiip ei mahuta
0,6B–3,5B jagatud plokki, nii et iga läbimine loeb kaalud
DDR4 mälust uuesti ja programmeerib makro ümber. LoopSlice
kasutab ära seda, et järjestikuste loopide olekud on
sarnased: veeru aktivatsiooni delta ja 4-bitise vastuse
taaskasutus ühel W8 paigutusel. Sügava loopi ja koonduva
olekuga Huginn-3.5B 32 loopi juures langeb päringu viivitus
autori simulatsioonis 35,7 protsenti ja decode viivitus
40,1 protsenti tiheda W8 CIM vastu; madala loopi mudelitel
(Ouro, ARLoop, Huginn-M) langeb sama riistvara tagasi
bititäpsele veerulõikamisele ilma kvantimisveata. Nangate45
200 MHz juures lõikab jagatud esiosa sünteesipinda 43,7
protsenti ja 512 KiB ajaloo puhver püüab enamiku täisajaloo
kasust.

**Teooria:** loop liigub mudeli omadusest tarneahela
omaduseks. Dory2.0 (pakk 302) müüb loopi arvutuse
elastsusena, Grok 4.8 (pakk 362) paneb loopi lipulaeva,
GLM-5.4 loop on kaaludes väljas; LoopSlice näitab järgmist
astet, kus kiip ise eeldab, et sama kaal läbitakse mitu
korda ja olek koondub. Piir on tõend: üks autor, simulatsioon
ja süntees, ränikiipi ei ole ja koondumise eeldus kehtib
ainult sügava loopi mudelitel; madal loop maksab sama
riistvara peal täishinna.

## Loendus ja järjekorda

Loendusmeetod: katmata 3, uut baasmudelit 0/3 (Swallow ja
IteraCoder on võõra baasi kohandused, LoopSlice on
riistvarapaper), kaalud väljas 2/3, mõlemad Apache 2.0,
sõltumatu skoor 1/3 osaliselt (Swallow LLM-jp tabelis 71,8),
eesti keel 0/3. Järjekorda 1214–1216.

Allikad:
- https://swallow-llm.github.io/gptoss-swallow.en.html
- https://minerka.com/stories/swallow-gpt-oss-20b-v0-2/
- https://localmodelwatch.tsuchitsuchi.com/en/2026/12/24/gpt-oss-swallow-20b-guide/
- https://huggingface.co/IteraCompute/IteraCoder-9B-v3
- https://huggingface.co/IteraCompute/IteraCoder-9B-v3-GGUF
- https://huggingface.co/IteraCompute/IteraCoder-9B-v2
- https://arxiv.org/abs/2612.38614v1
