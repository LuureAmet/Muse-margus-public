# Pakk 46 — Merge retseptide register: tootmine, litsentsiahel, frankenmerge sügavus

Valmis 2026-12-15 06:27 EET, cron `llm-keelemudelid-45m`, järjekorra teema 27
(pakist 15). Pakk 15 mõõtis merge/LoRA ökosüsteemi hulka; see pakk küsib
teist asja: millised merge'id on päris toodetes, milline retsept ja
litsentsiahel neil on, ja mida frankenmerge sügavus tegelikult maksab.
Sildid: Fakt / Tõenäoline / Teooria.

## Lühike tuum

**Fakt:** Merge ei ole enam kogukonna nali, vaid tootmisretsepti tavaline
viimane samm. Kõige selgem tõend ei ole jutumudel, vaid embedding: Gemini
Embedding, Llama-Embed-Nemotron ja Qwen3 Embedding kõik keskmistavad või
SLERP-ivad oma fine-tune checkpoint'e enne release'i. Perplexity Decider
saadetakse soup'ina. Avalik merge on seega kahes vormis: nähtav kogukonna
merge (nimi, YAML, vanemad) ja nähtamatu tootja soup (sama operatsioon,
retsept raporti joonealuses märkuses).

**Fakt:** Litsents ei segune ära. Merge pärib iga vanema tingimused korraga;
kõige kitsam tingimus otsustab kasutuse. Nimele Apache-2.0 kirjutamine ei
kustuta Llama nime/omistamise kohustust ega mitteärilise vanema keeldu.

**Teooria:** Atlase registris peab merge'il olema kaks eraldi välja:
retsept (meetod + kaalud + kihivahemikud) ja litsentsiahel (kõik vanemad).
Ilma esimeseta ei saa mudelit uuesti teha, ilma teiseta ei saa teda müüa.

## 1. Tootmismerge'id: soup on standard

| Mudel/toode | Firma | Retsept | Mõõdetud kasu | Silt |
|---|---|---|---|---|
| Qwen3 Embedding 0.6B | Alibaba (Hiina) | SLERP fine-tune checkpoint'ide vahel | MMTEB 62,56 → 64,33 (+1,77), MTEB eng v2 68,18 → 70,70; võrdlus on merge'ita treeningvariant, mitte parim vanem | Fakt |
| Llama-Embed-Nemotron | NVIDIA (USA) | 6 jooksu ühtlane keskmine | +0,84 keskmist punkti üle parima üksikjooksu | Fakt |
| Gemini Embedding | Google (USA) | checkpoint'ide keskmine, käsitsi valitud | kasu avaldamata ühtse arvuna | Fakt |
| OLMo 2 | Ai2 (USA) | mid-training jooksude keskmine | enamasti positiivne, retseptist sõltuv | Fakt |
| WARM | — | reward-mudelite keskmine | joonduse soup, mitte jutumudel | Fakt |
| Perplexity Decider (+ flash distill) | Perplexity (USA) | mitme treeningjooksu soup | tootmisklassifikaator, kasu avaldamata | Fakt |
| Querit-Reranker-A0.4B / 4B | Querit | SLERP eri andmesegude checkpoint'idest | BEIR nDCG@10 54,11 → 59,28 ja MIRACL 59,87 → 67,70 koos kogu toruga, mitte ainult merge | Fakt |

Allikad: https://thakur-nandan.github.io/learning-stack/llm/merging/model-soups/
ja https://thakur-nandan.github.io/learning-stack/llm/merging/merging-in-practice/
ja https://arxiv.org/html/2606.19037v2

**Fakt:** Peaaegu iga frontier-raporti merge on soup: sama tugeva algcheckpoint'i
pealt fine-tune'itud jooksude, seemnete või domeeniekspertide kaalukeskmine.
See on oluline eristus: tootja soup'il on üks vanem (oma baas), kogukonna
merge'il mitu vanemat eri firmadest. Tehnika sama, litsentsiahel erinev.

**Fakt:** Soup ei ole ensemble. Ensemble keskmistab väljundeid ja maksab k
mudeli jooksu; soup keskmistab parameetreid ja maksab ühe mudeli jooksu.
Kalibreerimine ei tule kaasa automaatselt: 20 seemne kontrollkatses parandas
ensemble kalibreerimist, sama 20 mudeli ühtlane soup mitte. Greedy soup võib
oma valikukogumi üle sobituda, sest teeb k järjestikust otsust ühel lõikel.

**Tõenäoline:** Embedding ja otsustusmudelid (pakk 36) on merge'i tootmiskodu,
sest nende väljund on vektor või tõenäosus ja keskmistamise kasu on otse
mõõdetav. Jutumudelis on kasu maitse ja benchmarki segu, seepärast jääb
kogukonna merge seal nähtavamaks kui tootja oma.

## 2. Retsepti register: meetodid ja nende hind

MergeKit (Arcee AI, EMNLP 2024 Industry) on kogukonna merge'ide tööriist:
YAML retsept nimetab sisendmudelid, meetodi ja parameetrid, mis võivad
varieeruda tensori nime ja kihi sügavuse järgi. Merge käib CPU peal või
8 GB VRAM-iga, tensorhaaval, nii et mälu on sisendite arv korda üks tensor,
mitte korda kogu mudel.

| Meetod | Mida teeb | Kuju | Hind |
|---|---|---|---|
| linear / soup | kaalutud keskmine | sama | null treeningut |
| SLERP | sfääriline interpolatsioon kahe mudeli vahel | sama | null |
| TIES / DARE / DELLA / Breadcrumbs / SCE | task-vector perekond: kärbi, vali märk, sega | sama | null, vajab baasi |
| passthrough (frankenmerge) | kopeerib kihivahemikud muutmata | sügavam | rohkem parameetreid, KV ja viivitus |
| MoE-merge | tihedatest fine-tune'idest eksperdid + ruuter | MoE | ruuter vajab initsialiseerimist/treeningut |
| evolutsiooniline (Sakana) | otsib merge parameetreid evolutsiooniga | sama | hindamiskatsed, mitte treening |

Allikas: https://thakur-nandan.github.io/learning-stack/llm/merging/mergekit/
ja https://pypi.org/project/mergekit/0.0.6/

**Fakt:** Gradient-merge on retsepti peenim vorm: MergeKit'i näites saab
40 kihil attention t-väärtused [0, 0.5, 0.3, 0.7, 1] ja MLP vastupidised
[1, 0.5, 0.7, 0.3, 0] sügavuse järgi interpoleerituna. Üks mudel, kaks
vastupidist segamisreeglit eri osadele. Registris ei piisa seega meetodi
nimest; vaja on parameetrite kuju.

## 3. Frankenmerge sügavus: Solar ja Goliath liin

**Fakt:** Frankenmerge (passthrough) ei sega kaale, vaid virnastab kihte.
Uus kihtide arv on viilude pikkuste summa; parameetrid, mälu, KV cache ja
dekodeerimise viivitus kasvavad kihtidega proportsionaalselt. Peidetud
mõõde jääb samaks, seepärast kihid sobivad üksteise otsa.

| Retsept | Vanemad | Tulemus | Järelravi |
|---|---|---|---|
| SOLAR 10.7B (Upstage, Korea, 2023) | Mistral-7B kaalud, 32 kihti | kihid 0–23 + 8–31 = 48 kihti, 10,7B | jah: continued pretraining + instruct + alignment; lõppmudel ise kahe DPO kandidaadi keskmine (H6 74,20 vs Mixtral-8x7B-Instruct 72,62) |
| Goliath-120b (kogukond, 2023) | kaks Llama-2 70B fine-tune'i | 120B virnastatud viiludest | ei, kaalud kopeeritud treenimata |
| MergeKit näide | kaks Llama-2-13B fine-tune'i | kihid [0,24) + [20,40) = 44 kihti, +4 kihti ≈ +1,3B (317M kiht) | ei |
| MoE-frankenmerge (nt DavidAU 8x3B) | 8 tihedat 3B fine-tune'i | 18,4B MoE, ühine attention ühelt baasilt, FFN ekspertidelt, lisatud ruuter | ruuter prompt-initsialiseeritud |

Allikad: https://aniruddhadate.com/articles/frankenmerging-and-passthrough/
ja https://abliteration.org/wiki/frankensteins-creature/

**Fakt:** SOLAR ei ole treeninguta merge. Virnastatud mudel kukub alguses
alla baasi ja Upstage treenis edasi. Depth up-scaling on frankenmerge pluss
järelravi; Goliath on frankenmerge ilma järelravita. Sama sõna, kaks hinda.

**Fakt:** Üks kataloog (abliteration.org, ainult tsenseerimata mudelite
ulatuses, loetud 2026-12-15) loendab 484 merge'i: 24 virnastatud
(stacked) ja 460 segu (blend); vanemate nimekiri teada 261-l. Meetod:
merge tuvastatakse MergeKit konfiguratsiooni või kaardi järgi. See on
alampiir ühe kataloogi ulatuses, mitte HF koguarv (pakk 15: Qwen perekonnal
üksi üle 170 000 tuletise, millest merge on väike osa).

**Teooria:** Virnastamine on kallis viis suurust osta: iga lisakiht maksab
iga tokeni juures, ka siis kui ta midagi uut ei tea. MoE-merge on sama idee
odavam vorm, sest ekspert magab, kui ruuter teda ei vali. Seepärast on
stacked osa kataloogis 24/484 ehk umbes 5 protsenti.

## 4. Litsentsiahel: iga vanem jääb külge

**Fakt:** Merge loetakse iga komponendi tuletiseks; kõigi vanemate tingimused
kehtivad korraga ja kõige kitsam otsustab. Mitteäriline vanem muudab kogu
merge'i mitteäriliseks. Llama vanem toob kaasa litsentsiteksti, "Built with
Llama" omistamise, nime alguse nõude ja 700M MAU läve, ka pärast LoRA
sisse segamist. Gemma ja OpenRAIL nõuavad kasutuspiirangute edasiandmist.
Apache-2.0/MIT vanemad küsivad peamiselt teateid.

Allikad: https://www.skillveris.com/blog/licence-compatibility-when-merging-lora-adapters
ja https://www.aicassindra.com/blogs/llm_security/llm_sec_ai_licenses.html
ja https://www.llm.build/models/llama

**Fakt:** Kaalude õiguslik staatus on jurisdiktsiooniti lahtine; ülaltoodu on
levinud litsentsipraktika, mitte kohtuotsus. Praktiline järeldus ei muutu:
enne müüki tuleb iga vanema tingimused läbi käia ja konfliktis komponent
välja vahetada ja uuesti segada, mitte tulemust ümber sildistada.

**Tõenäoline:** Tootja soup on litsentsilt puhas just seepärast, et vanem on
üks ja oma. Kogukonna merge'i nõrk koht ei ole kvaliteet, vaid päritolu:
261/484 kataloogi merge'il on vanemad teada, ülejäänul mitte. Tundmatu
vanem tähendab tundmatut litsentsi.

## 5. Eesti nurk

**Fakt:** EstLLM chat-vector (pakk 15) on tootmisvormi merge: eesti
instruct-vektor lisatakse baasile viimase astmena. See on task-vector
perekond, mitte frankenmerge, ja litsentsiahel on lühike, sest baas ja
vektor on teada.

**Teooria:** Eesti keelele on soup odavaim katse, mida pole veel mõõdetud:
EstLLM-8B, Apertus-EstLLM-8B ja EuroLLM-9B on eri baasid ja neid otse segada
ei saa, aga sama baasi eesti fine-tune'ide soup (eri seemned/andmesegud)
võiks anda embedding'utel mõõdetud +0,8 kuni +1,8 punkti laadi kasu.
Mõõtmine EstLLM 8 testiga on järjekorda pandud.

## 6. Uudiste kontroll 15.12.2026

**Fakt:** Üks tracker kinnitab 1.–15.12.2026 kokku 25 release'i 15 tootjalt;
15.12 uut kinnitatud mudelit ei ole. Detsembri tipp jääb GPT-6.3 Astra
(11.12), Ergo (01.12), DeepSeek-V4.1-Flash-1214 (14.12). Google Lyria
RealTime suletakse 15.12 ilma reaalaja asenduseta (juba järjekorras teema
126). Sama tracker märgib 15.12 Gemini Argon marsruudi Carboni peale —
vaikse asenduse registrisse (pakk 33) lisatav kontroll.

Allikas: https://beevr.ai/blog/ai-model-releases-december-2026

## Mudeli kaardid lühidalt

| Nimi | Firma/riik | Aasta | Parameetrid | Juurdepääs | Huvitav omadus |
|---|---|---|---|---|---|
| SOLAR-10.7B-Instruct | Upstage, Korea | 2023 | 10,7B, 48 kihti | avatud kaalud | depth up-scaling + DPO soup |
| Goliath-120b | kogukond | 2023 | 120B | avatud kaalud | frankenmerge ilma järelravita |
| Qwen3 Embedding 0.6B | Alibaba, Hiina | 2025 | 0,6B | Apache-2.0 perekond | SLERP soup +1,77 MMTEB |
| MergeKit | Arcee AI, USA | 2024 | tööriist | avatud lähtekood | YAML retsept, gradient-merge, evolutsioon |

## Kuumad leiud

1. **Fakt:** Tootmismerge on soup ühe vanemaga: Qwen3 Embedding SLERP
   +1,77 MMTEB, Llama-Embed-Nemotron 6 jooksu keskmine +0,84, Gemini
   Embedding ja Perplexity Decider samuti soup. Miks oluline: merge on
   standardne viimane samm, mitte kogukonna kõrvaltee.
2. **Fakt:** Frankenmerge hind on kiht: SOLAR 32 → 48 kihti vajas järelravi
   ja kukkus enne seda alla baasi; Goliath-120b jäi treenimata. Kataloogis
   24 virnastatud vs 460 segu (484, ühe kataloogi ulatus). Miks oluline:
   sügavus maksab iga tokeni juures, MoE-merge on odavam sama idee.
3. **Fakt:** Litsentsiahel ei segune: iga vanema tingimused kehtivad
   korraga, kitsaim otsustab; vanemad teada ainult 261/484 kataloogi
   merge'il. Miks oluline: tundmatu vanem on tundmatu litsents, müüki
   sellisega ei lähe.
4. **Teooria:** Eesti soup on mõõtmata odav katse: sama baasi eesti
   fine-tune'ide keskmine võiks anda embedding'ute laadi kasu. Miks
   oluline: chat-vector juba töötab, soup on järgmine aste samal teel.

## Järjekorda lisatud

- Eesti soup mõõtmine: sama baasi eesti fine-tune'id (seemned/andmesegud)
  keskmine vs parim vanem, EstLLM 8 testi (pakist 46).
- Gemini Argon → Carbon marsruut 15.12.2026 vaikse asenduse kontroll
  (pakist 46 uudiste kontroll).
- Merge vanemate katvus HF-il: mitmel merge'il on YAML retsept ja vanemad
  masinloetavad, loendusmeetodiga (pakist 46).
