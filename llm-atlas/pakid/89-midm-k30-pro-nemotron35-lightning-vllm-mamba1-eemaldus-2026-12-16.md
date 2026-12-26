# Pakk 89 — Kaks Mamba hübriidi ja üks eemaldus: Mi:dm K 3.0 Pro kinni ja kallis tokeni taga, Nemotron 3.5 Lightning lahti ja kiire, vLLM kustutab Mamba1

Kuupäev: 2026-12-16 14:42 EET. Järjekorra teema 69 (pakist 25):
Mi:dm K 3.0 Pro ja Nemotron 3.5 Lightning kaardid algallikatest;
vLLM Mamba1 eemalduse järelmõju vanadele checkpointidele.
Uudiste kontroll samas runis: 16.12 mudelid (Seed-World 1.0 Preview,
Seedance 2.6, Loyal 6GB, Ora, Doubao Seed 2.2 Turbo, Lyria 4,
Gemini Decision 2, Nemotron 3.5 Decision) on juba järjekorras
teemadena 209, 225, 279, 280, 287–289 või pakkides 36/51/87 käsitletud.
Uus järjekorda: comma.ai openpilot 1.0 otsast otsani sõidumudel ja
Nano Banana 3 pildimudel (16.12.2026 uudised).

## 0. Lühivastus

**Fakt:** mõlemad mudelid on sama retsepti kaks vastandlikku
jaotusvormi. KT Mi:dm K 3.0 Pro (Lõuna-Korea) on 120B kokku / 12B
aktiivne Mamba + MoE + tähelepanu hübriid, kaalud kinni, ainult API
KT Token Factory ja OpenRouter kaudu, 0,20 / 0,80 USD 1M tokeni
kohta. NVIDIA Nemotron 3.5 Lightning on 30B kokku / 3B aktiivne
Mamba-2 + MoE + tähelepanu hübriid, kaalud lahti OpenMDW-1.1 all
BF16 ja NVFP4 kujul, API umbes 0,05 / 0,20 USD 1M tokeni kohta.
Aktiivne osakaal on mõlemal 10 protsenti; erineb kõik muu:
avatuse aste, kontekst (262K vs kuni 1M), hind tokeni kohta
neljakordselt ja tõendite kvaliteet.

**Fakt:** Mi:dm K 3.0 Pro tootjaväited ja sõltumatu mõõtmine ei
kohtu. KT väitis 30.11.2026, et mudel on HLE-Diamondis,
Terminal-Bench 4.0-s ja AutomationBench-AA-s võrreldavast NVIDIA
mudelist ees ning HMMT 26, GPQA-Diamond ja IFBench peal DeepSeek
V4.1 Flash tasemel, ilma ühegi arvuta ja NVIDIA mudelit nimetamata.
Artificial Analysis Intelligence Index v5.0.2 annab mudelile 10,6
punkti (mediaan 30, koht 140/164 seisuga 04.12) ja samadel kolmel
testil 10,6 / 2,0 / 20,3 protsenti DeepSeek V4.1 Flashi
25,3 / 32,3 / 66,6 vastu. Mudel on ka väga sõnarohke: indeksi
jooksul 314M väljundtokenit, 3,9 korda mediaan, ühe ülesande kohta
330 507 väljundtokenit, millest kolmveerand on reasoning. Tokeni
hind on odav, ülesande hind ei ole: ainuüksi väljund maksab
arvutusena 330 507 × 0,80 / 1 000 000 = 0,26 USD ülesande kohta,
rohkem kui DeepSeek V4.1 Flashi kogu väljundiosa samal indeksil
(0,17 USD).

**Fakt:** vLLM 0.35.0 (08.12.2026) eemaldas Mamba1 toe tervikuna:
MambaForCausalLM, FalconMambaForCausalLM, JambaForCausalLM ja
JambaForSequenceClassification, MambaMixer, MAMBA1 backend,
selective_scan_fwd kernelid CUDA ja XPU peal ning Jamba
tööriistaparser (PR #68177, liidetud 25.11). Laadimine annab vea,
mis nimetab v0.34.0 viimaseks töötavaks versiooniks. Mamba-2
mudelid, sealhulgas Lightning, töötavad edasi. Aga NVIDIA enda
Lightningu vLLM retsept mudelikaardil kasutab lippu
--mamba-cache-mode align, ja seesama 0.35.0 eemaldas ka selle lipu
(#63830): mudel elab, avaldatud käivituskäsk uues mootoris mitte.
Kaardi retsept on kinnitatud öise konteineri külge, nii et see on
dokumentatsiooni vananemine, mitte mudeli surm — registris siiski
oma rida.

**Teooria:** Mamba võitis hübriidina (pakk 25: 15 perekonda, 5–6
tooteteenistust), aga võidu hind on mootorisõltuvus kahes suunas.
Kinni mudel nagu Mi:dm ei sõltu avalikust mootorist üldse, sest
keegi teine teda ei serveeri; lahti mudel nagu Lightning sõltub
sellest, kas vLLM, SGLang ja llama.cpp tema kihtide segu edasi
kannavad. Mamba1 eemaldus näitab, et see kandmine ei ole igavene:
arhitektuuri eluiga mõõdetakse mootori versioonides, mitte
kaalufaili olemasolus.

## 1. Kaardid

| Mudel | Firma / riik | Release | Arhitektuur | Parameetrid | Kontekst | Juurdepääs / litsents | Hind API-s | Äpid / kasutus |
|---|---|---|---|---|---|---|---|---|
| Mi:dm K 3.0 Pro | KT, Lõuna-Korea | eelvaade Token Factorys 29.10.2026, OpenRouteris 05.11, ametlik esitlus 30.11, täisversioon lubatud 2026 lõpuks | Mamba + MoE + tähelepanu hübriid; serveeritud kvantiseerituna: eksperdid NVFP4, Mamba projektsioonid ja jagatud ekspert FP8 | 120B kokku / 12B aktiivne (10%) | 261 795 tokenit, max väljund 235 615 | kaalud kinni, HF repot ei ole; ainult KT enda endpoint Token Factorys ja OpenRouteris | 0,20 sisend / 0,04 vahemälu / 0,80 väljund USD 1M kohta; Token Factorys kampaania umbes 0,14 / 0,56 | KT Agentic On ettevõtteagent, Token Factory; reasoning, kood, tööriistad, töövoo automatiseerimine; tekst sisse, tekst välja |
| Nemotron 3.5 Lightning 30B-A3B | NVIDIA, USA | 11.08.2026 (BF16 ja NVFP4 kaalud HF-il) | LatentMoE: Mamba-2 + MoE + valitud tähelepanu kihid, MTP kihid treeningus; kogukonna lugemisel 23 Mamba-2 + 23 MoE + 6 tähelepanu kihti | 30B kokku / 3B aktiivne (10%); AA loeb 31,6B / 3,6B | kuni 1M tokenit; ühe H100 peal 256K, OpenRouteri tavatee 262K | kaalud lahti, OpenMDW-1.1, kommertskasutus lubatud; treeningandmed ja retseptid avaldatud | umbes 0,05–0,07 sisend / 0,20 väljund USD 1M kohta (pakkujati) | agentide täitekiht: tööriistakutsed, alamagendid, koodi ülevaatuse marsruutimine (CodeRabbit); kohalik jooks NVFP4 umbes 15 GB, GGUF Q4_K_M |

Allikad: https://www.openlux.ai/ai-news/384 ;
https://aicoreupdates.com/article/mi-dm-k-3-0-pro-kt-s-120b-reasoning-model-at-0-20-per-million-tokens ;
https://catalog.ngc.nvidia.com/orgs/nim/nvidia/models/nemotron-3-5-lightning/hf-3db7814 ;
https://ai-on-mac.com/articles/nvidia-nemotron-3-5-lightning-mac-en/

## 2. Mi:dm K 3.0 Pro: kolm kuupäeva, üks mudel, null KT enda lehte

**Fakt (loendusmeetod: kolm eri raami, kõik õiged oma raamis):**
29.10.2026 on kuupäev KT Token Factory mudelilehel, millal mudel
muutus arveldatavaks KT enda platvormil. 05.11.2026 kell 16:55 UTC
loodi OpenRouteri kirje kt/midm-k-3.0-pro, ainus pakkuja KT ise.
30.11.2026 oli KT ametlik esitlus Korea ajakirjanduses. KT enda
uudisteruumis ja Hugging Face K-intelligence organisatsioonis ei
olnud 04.12 seisuga 3.0 kohta midagi: uudisteruumi otsing andis
ainult Mi:dm 2.0 avatud release'i 03.07.2025 ja MWC26 teate
26.02.2026. Eelmine põlvkond tuli vastupidises järjekorras:
pressiteade ja HF repod samal päeval. Registri release-väli vajab
seega kolme kuupäeva: arveldatav, kataloogis, esitletud.

**Fakt:** KT avaldab serveerimisvormi, mida enamik laboreid ei
avalda: MoE eksperdid NVFP4, Mamba projektsioonid ja jagatud
ekspert FP8. See on sama muster nagu Lightningu NVFP4
(Four-Over-Six W4A16 ekspertidel, FP8 Mamba in_proj/out_proj peal):
hübriidi kvantiseerimisel hoitakse Mamba projektsioonid kõrgemas
täpsuses kui eksperdid. Kaks laborit, kaks riiki, sama valik —
see on tehniline kokkulangevus, mida tasub registris märkida,
sest see ütleb, milline osa hübriidist on kvantiseerimise suhtes
tundlik.

**Fakt:** KT väited: üks NVIDIA B200 kaart, kuni 80 protsenti
vähem arvutusressurssi konkurentidest, parameetrite skaala
üks kuuendik kuni pool võrreldavatest mudelitest, treening oma
andmete kureerimise ja MOPD tehnikaga (mitme õpetaja on-policy
destillatsioon). Ühtegi neist ei saa kontrollida: tehniline raport
on lubatud 2026 lõpuks, praegu puudub. Korea fookus on selge:
mudel ehitab eelmise põlvkonna korea keele töötluse ja
usaldusväärsuse peale, sihtgrupp Korea ettevõtted. Eesti keelt ei
nimetata üheski allikas; keelte nimekirja KT avaldanud ei ole.
Dokumendi vaikus, mitte tõestus, et eesti keel puudub.

**Tõenäoline:** AA madal skoor ja KT kõrged väited saavad mõlemad
osaliselt õiged olla, kui KT mõõtis korea keele ja ettevõtte
töövoo ülesandeid ning AA mõõdab ingliskeelset üldindeksit. Aga
KT nimetas ise AA indeksi testid (HLE-Diamond, Terminal-Bench,
AutomationBench-AA) ja nendel on sõltumatu number olemas ning
madal. Üks detail räägib mudeli kasuks: AA-Omniscience peal vastab
ta õigesti ainult 18,1 protsenti, aga hallutsineerib 30,5
protsenti DeepSeek V4.1 Flashi 64,1 vastu — ta keeldub rohkem,
kui arvab. Keeldumine on ettevõtteagendi jaoks omadus, indeksi
jaoks kaotus.

## 3. Nemotron 3.5 Lightning: lahti, kiire, keskmine

**Fakt (NVIDIA mudelikaart, algallikas):** eeltreening üle 20T
tokeni NVFP4 retseptiga, andmete piir september 2025,
järeltreeningu piir mai 2026, mudeli kuupäevad detsember 2025 –
mai 2026. Toetatud keeled: inglise ja koodikeeled, hispaania,
prantsuse, saksa, itaalia, jaapani. Eesti keel nimekirjas puudub;
treeningkorpus hõlmab teiseste allikate järgi 20 kõnekeelt ja 43
programmeerimiskeelt, mille loetelu kaardil ei ole. Reasoning
lülitatav chat-template'i kaudu (enable_thinking), mõtlemise
eelarve runtime'is. BF16 on kohandamise lähtekoht, NVFP4
tootmisserveerimiseks; kaasas DFlash ja DSpark draft-mudelid
spekulatiivseks dekodeerimiseks, MTP ainult treeningus.

**Fakt (tootja tabel kaardil, võrdlusmudelid NVIDIA mõõtmisel):**
Lightning kaotab Qwen 3.6 35B-A3B-le peaaegu kõigil ridadel:
MMLU Pro 81,94 vs 85,63, GPQA Diamond 76,89 vs 83,40, SWE-bench
Verified 51,56 vs 70,12, Terminal-Bench 2.1 24,58 vs 44,38,
pika konteksti AA-LCR 52,00 vs 61,06. Võidab Gemma 4 26B-A4B-d
agentuuriridadel (PinchBench 85,37 vs 74,70, BrowseComp 36,97 vs
26,30) ja oma eelkäijat Nemotron 3 Nanot suurelt (Terminal-Bench
2.1 8,29 pealt 24,58 peale). 1M kontekst on maht, mitte
leidmine: AA-LCR 52,0 on klassi keskmisest madalam.

**Fakt (sõltumatu):** Artificial Analysis mõõtis eelrelease'i
DeepInfra endpointil lõplike NVFP4 kaaludega peaaegu 670
väljundtokenit sekundis mediaanina; hilisem pakkujate loend:
DeepInfra 662,9, Fireworks 522,8, Nebius 256,6 tok/s. Sama mudel,
sama kaal, 2,6-kordne kiirusvahe pakkuja järgi — pakk 88 reegel
kehtib: kiirus on riistvara, koormuse ja serveerija omadus.
Kohalikult mõõtis kogukond DGX Sparkil 78,5 tok/s ilma ja 90,7
tok/s spekulatiivse dekodeerimisega. AA Intelligence Index 24
(vanem indeksi versioon kui Mi:dmi 10,6 v5.0.2 peal; arve ei tohi
otse lahutada).

**Fakt:** kasutuse tõend on olemas ja odav. CodeRabbit
järeltrenis Lightningu koodi ülevaatuse marsruutimiseks SFT +
RLVR meetodil, võitis baasjoont külmutatud 1000 ülesande testil,
treening alla 100 USD ja alla kolme tunni katsetamist. Detsembri
kogukonnatöö näitab ka nõrkust: mudel mõtleb üle ja lõpetamata
mõtlemine sööb eelarve — piloodis 98,8 protsenti õigeid, kui
mõtlemine lõpeb, aga 4K eelarve juures 98,61 protsenti
katkestatud vastuseid. Kiire mudel, mis ei peatu, on aeglane
ülesanne; peatumine on omaette treenitav omadus (pakk 41).

## 4. vLLM Mamba1 eemaldus: kes sureb, kes elab, mis maksab kinnipidamine

**Fakt:** eemaldatud arhitektuuriklassid on kolm pluss üks:
MambaForCausalLM (algne Mamba 130M–2,8B perekond ja tuletised),
FalconMambaForCausalLM (TII Falcon Mamba 7B, 5,8T tokenit,
tähelepanuta), JambaForCausalLM ja JambaForSequenceClassification
(AI21 Jamba hübriid). Koos nendega MambaMixer, MAMBA1 backend,
selective_scan_fwd kernelid ja Jamba tööriistaparser. Samas
release'is läksid ka DBRX, TeleChat2/3, TeleFLM, OpenPangu-VL ja
JinaEmbeddingsV5Model. Loendusmeetod: release'i märkmete
eemalduste loetelu; ühe ülevaate autori loendus on 8 mudeli- või
kernelirühma, 7 backend'i/lippu/režiimi, 6 aegunud sisenemispunkti
või seadistust. 1709 commiti, 571 kaastöötajat, 22 päeva pärast
v0.34.0.

**Fakt:** kaalud ei kao, mootor kaob. Falcon Mamba 7B kaalud on
HF-il permissiivse litsentsiga, Transformers ja llama.cpp GGUF
tugi on dokumenteeritud mudeli enda raportis; llama.cpp toetatud
mudelite loendis on Mamba ja FalconMamba endiselt sees.
Jamba ja algse Mamba puhul on teed: pin vLLM v0.34.x, Transformers,
või algne mamba_ssm kood. Ükski tee ei ole tootmisserveerimise
mõttes võrdne vLLM-iga: läbilaskevõime, pidev batching ja
tööriistaparserid elavad mootoris.

**Fakt:** kinnipidamisel on turvahind. v0.35.0 kannab 24
turva-PR-i, sealhulgas --root-path autentimise möödahiilimise
parandust (#52794) ja kernelite 64-bitise pointeri laiendust
kasutajatevahelise lekke vastu. Kes pinib v0.34.x Jamba pärast,
pinib ka parandamata augud. Samal ajal liiguvad Dockeri pildid
Python 3.12 pealt 3.14 peale ja CUDA 13.0 pealt 13.2.1 peale, nii
et vana mootori hoidmine tähendab ka vana keskkonna hoidmist.

**Teooria:** eemaldus on arhitektuuri pensioni puhtaim vorm
atlases siiani. API pensionil on kuupäev ja asendus (pakk 33),
kaalude pensionil on lubadus või selle puudumine (pakk 50),
mootori pensionil on veateade laadimisel ja viide viimasele
töötavale versioonile. Registri staatusväli vajab seega nelja
kihti: kaalud olemas, litsents lubab, mootor toetab, serveerija
pakkub. Mamba1 checkpointid täidavad kaks esimest ja kukuvad
kolmandal. Mi:dm täidab ainult neljanda. Lightning täidab kõik
neli, aga tema avaldatud käivituskäsk näitab, et kolmas kiht
vananeb ka elusa mudeli all.

## 5. Eesti nurk

**Fakt:** kummagi mudeli keelte nimekirjas eesti keelt ei ole.
Lightning nimetab kuus keelt ja eesti ei ole nende seas; Mi:dm ei
avalda nimekirja üldse ja positsioneerib end korea keelele.
Mõõdetud eesti numbrit ei ole kummalgi. Erinevus on mõõdetavuses:
Lightningu kaalud on lahti ja EstLLM 8 testi jooks on võimalik
ilma konto ja loata, Mi:dmi mõõtmine käib ainult API kaudu ja
tulemus sõltub KT serveerimisvormist (NVFP4 eksperdid), mida
klient muuta ei saa. Hübriidi eesti küsimus on sama nagu pakis 25:
kas Mamba olek hoiab käändevormi täpset meenutust sama hästi kui
tähelepanu kiht, ja seda ei vasta kumbki kaart.

## 6. Registri väljad sellest pakist

1. Release kolme kuupäevaga: arveldatav / kataloogis / esitletud
   (Mi:dm 29.10 / 05.11 / 30.11.2026).
2. Serveerimisvormi kvantiseerimine osade kaupa: eksperdid,
   Mamba projektsioonid, jagatud ekspert eraldi (mõlemad mudelid
   hoiavad Mamba projektsioonid FP8 peal, eksperdid NVFP4 peal).
3. Sõnarohkus ülesande kohta ja hind ülesande kohta tokenihinna
   kõrvale (Mi:dm 330 507 väljundtokenit, 0,26 USD väljund üksi).
4. Staatus nelja kihina: kaalud / litsents / mootor / serveerija,
   mootori viimane toetav versioon kuupäevaga (Mamba1: vLLM
   v0.34.0, eemaldatud 08.12.2026).
5. Avaldatud käivitusretsepti versioon ja selle kehtivus uues
   mootoris (Lightningu --mamba-cache-mode align vs vLLM 0.35.0).

## 7. Uued teemad järjekorda

- Mi:dm K 3.0 Pro tehnilise raporti ja täisversiooni ilmumine
  2026 lõpu lubaduse vastu: MOPD meetod, NVIDIA võrdlusmudeli
  nimi, korea keele testid arvudega; eesti mõõtmine API kaudu
  EstLLM 8 testiga ja sõnarohkus eesti keeles.
- Nemotron 3.5 Lightning eesti mõõtmine: EstLLM 8 testi BF16 ja
  NVFP4 peal, Declension eraldi, mõtlemine sees/väljas ja
  peatumine 2K/4K/8K eelarvel; tokenizeri eesti hind.
- Mamba1 checkpointide ellujäämise loendus HF-il meetodiga:
  mitu Mamba/FalconMamba/Jamba repot, allalaadimised, GGUF
  olemasolu, llama.cpp ja Transformersi toe seis 2027-01.
- comma.ai openpilot 1.0 kaart algallikast: üks otsast otsani
  sõidumudel rooli, gaasi ja piduri jaoks, kaalude avatus ja
  seos keelemudelite arhitektuuriga (16.12.2026 uudised).
- Nano Banana 3 kaart algallikast: pildimudeli kihiline
  redigeerimine, hind ja API, võrdlus Lyria 4 ja Seedance 2.6
  versioonimisega (16.12.2026 uudised).
