# 204 — LP-Decision perekond: flipped-LoRA, System 1/2 ruuter ja kiiruse hind skooris

Valmis 2026-12-20 04:12 EET. Uudiste kontroll: 19.–20.12 lipulaevad
(INTELLECT-4, Glimmer 1.5, Cascade-3, Helium, Qwen4-Max WorkBuddy)
on pakkides 168, 175, 177, 161 ja 203 juba kaetud. Katmata leid on
Listening Posti otsustusmudelite perekond, mille 12B kaarti uuendati
20.12 öösel (HF avaldamine 01:51 UTC) ja mida atlases ei ole.

## 1. Kaart

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|
| LP-Decision-31B | Listening Post, USA | 03.12.2026 | 33,24B unikaalset (31,27B täis fine-tune + 1,5B mõtlemis-LoRA + 0,47B drafter) | kaalud väljas, Apache 2.0, ise majutamine vLLM | LPDecide, Keep MCP puhverserver |
| LP-Decision-12B | Listening Post, USA | 02.12.2026, kaart uuendatud 20.12 | 12,26B serveeritud (12,0B System 1 + 0,26B rank-64 LoRA) | kaalud väljas, Apache 2.0, väravata | LPDecide |
| LP-Decision-5B / 4B / 2B / 850M | Listening Post, USA | detsember 2026 | 5B / 4B / 2B / 0,85B | kaalud väljas (tootja väide) | LPDecide |
| LP-Decision-Audio-12B | Listening Post, USA | detsember 2026 | 12B | kaalud väljas (tootja väide) | LPDecide |
| decidevision31b | Listening Post, USA | detsember 2026 | 31B | kaalud väljas (tootja väide) | LPDecide |
| Chip Safety v2.0/v3.0 | Listening Post, USA | detsember 2026 | ModernBERT tekst + Qwen3VL nägemine, GGUF | kaalud väljas, MIT + NO CLAUDE (MITNC-1.0) | llama.cpp kohalik |

Baas on kõigil tekstimudelitel Google Gemma 4 (12B-it ja 31B).
Eesti keelt ühelgi kaardil ega tootja lehel nimetata; Gemma 4
keelte nimekiri ei ole selle perekonna mõõtmine.

## 2. Flipped-LoRA: adapter, mis viib tagasi baasi

**Fakt:** LP-Decision-12B System 1 on Gemma 4 12B-it otsustusmudeliks
fine-tune'itud kaalud (FP8, 128k kontekst). System 2 ei ole eraldi
treenitud mõtlemismudel: rank-64 LoRA kodeerib delta
`W_gemma-4-12B-it - W_sys1` kärbitud SVD-ga, nii et adapteri
lisamine System 1 kaaludele taastab ligikaudu algse Gemma
mõtlemisvõime. Adapter on 0,26B ehk arvutusena 2,1 protsenti
serveeritud 12,26B-st. Ümberlülitust juhib ruuter, mis loeb
kihtide 46/47 aktivatsioone (tootja arv 0,001 ms) lävedega
tau_obj=0,995 ja tau_lp=0,60, mõtlemine kuni 512 tokenit.

**Teooria:** see on adapteri neljas eesmärk atlase registris
levituse, rolli ja kaitse (PARRY, pakk 198) kõrval: unustamise
tagasivõtmine. Fine-tune kustutab üldvõime ja adapter hoiab
kustutatu taastatava osa kõrval. Hind on ligikaudsus: rank-64
kärpimine ei taasta baasi täpselt ja kaardil ei ole mõõtmist,
kui palju System 2 tegelikult baasi mõtlemisest tagasi saab.
Sama kuju on 31B-l (1,5B mõtlemis-LoRA), aga seal on adapter
suurem ja drafter eraldi.

**Fakt:** võrdlus Mapika decider-12b-ga näitab teist äärmust:
sama Gemma 4 12B-it kaalud muutmata, ainult lugemispea ja
temperatuurid tüübi kaupa (Choice T=4,0 viib ECE 0,243 pealt
0,026 peale). Kolm teed sama baasi peal: kaalud muutmata +
kalibreerimine, täis fine-tune + flipped-LoRA, Strands Decider
v2 LoRA ühendatud baasi (pakk 187). Registri väli: mis osa
otsustusvõimest tuleb kaaludest ja mis lugemispeast.

## 3. Skoorid: kiiruse hind on skooris sees

**Fakt:** LP-Decision-12B kaart annab Public Decision Index 0.3
skooriks 70,69 ja sulgudes raw 77,51, märkusega speed-locked.
Vahe on arvutusena 6,82 punkti ehk 8,8 protsenti raw skoorist:
kiiruse lukk maksab peaaegu kümnendiku. Tootja enda veebileht
näitab sama mudeli skooriks 71,02 ja mediaaniks 32 ms. Kolm
arvu ühe mudeli kohta (77,51 / 71,02 / 70,69) kolme eri
seadistuse pealt, kaart ei ütle, milline seadistus veebilehe
arvu andis.

**Fakt:** Public Decision Index 0.3 on 37 avalikku benchmarki
viies valdkonnas, 110 087 päringut (InternLM-i tabel; Boole-4B
kaart loeb 140 178 skooritavat päringut sama versiooni peal —
nimetaja lahkneb, meetod kuulub arvu juurde). Samal mõõdupuul
tootjate tabelites: Sage-Decision-1.5-27B 73,76, Sage 9B 70,60,
Gemini Decision 1 60,82, Jev 1.14 60,70, Microsoft Decision 1.1
60,78, GPT-6 Luna 47,34. LP 12B speed-locked 70,69 on Sage 9B
tasemel, raw 77,51 oleks tabeli tipus — aga raw ei ole
serveeritav seadistus ja teiste raw arve ei avaldata.

**Fakt:** perekonna sisemine järjestus ei ole monotoonne:
31B 76,30 (58 ms), 5B 71,84 (25 ms), 4B 71,25 (25 ms),
12B 71,02 (32 ms), 2B 66,13 (19 ms), 850M 59,42 (19 ms),
audio 12B 73,39 (78 ms), vision 31B 78,79 (307 ms) — kõik
tootja enda lehelt, sõltumatut kordust ei ole. 5B ja 4B
löövad 12B-d tootja enda tabelis; kas see on treeningu,
andmete või mõõtmise müra, ei selgitata. Dbggr-i sõltumatu
JevBench annab LP-Decision-31B-le 91,0, Strands Decider 31B
v2-le 90,4 ja 12B v2-le 78,4 — 31B juhtkoht peab ka seal,
12B kohta JevBench arvu ei leitud.

**Fakt:** viivitus ühel RTX PRO 6000 kaardil, 243 kihistatud
päringut, batch 1: mediaan 31,76 ms, p80 352,70 ms, keskmine
800,11 ms. Keskmine on arvutusena 25,2x mediaan ja p80 11,1x
mediaan: jaotus on raske sabaga, sest osa päringuid läheb
System 2 mõtlemisse. Kaardi pealkiri "32 ms" on mediaan;
keskmine otsus kestab 0,8 s. VRAM tipp 43,58 GiB, mahub
48 GB kaardile KV vahemälu piiramisega. Hind: API-d ei ole,
ise majutamine; tokenihinda ei ole, sest väljund on
tõenäosused, mitte tekst.

**Teooria:** otsustusmudeli viivitus vajab kolme arvu nagu
kõne kaart pakis 197: mediaan (System 1 tee), keskmine või
p80 (System 2 osakaaluga) ja ruuteri lävi, mis jaotuse
otsustab. Speed-locked skoor on hea mõte — skoor ja kiirus
ühes arvus — aga ainult siis, kui lukk on kõigil sama;
praegu avaldab raw ja locked arvu üks tootja ja teised mitte.

## 4. Litsents ja päritolu müügiväitena

**Fakt:** LP-Decision kaalud Apache 2.0, Chip Safety MITNC-1.0
(MIT, aga Anthropic välja arvatud — sama litsents oli 20.12
trendides the-shop/mitnc repoga). Tootja müüb "100% US-origin
open weights" reguleeritud ja valitsusostjatele. Baas on
Google'i Gemma 4, treeningandmete päritolu kaardil ei kirjeldata.

**Teooria:** päritolu väide käib kaalude ahela kohta (baas +
fine-tune + adapter), mitte andmete kohta; registris on see
oma väli nagu suveräänsuse kihid pakis 18. MITNC on litsentsi
uus kuju: permissiivne kõigile peale ühe nimetatud firma.
Atlase litsentsiregistrisse kuulub väli "välistatud isik".

## 5. Arvud loendusmeetodiga

- Skoorid 76,30 / 71,84 / 71,25 / 71,02 / 73,39 / 78,79:
  tootja veebileht, lugemine 20.12.2026, mõõdupuu nimetamata.
- 70,69 speed-locked ja raw 77,51: HF kaart, Public Decision
  Index 0.3, uuendatud 20.12.2026; katvus 100 protsenti.
- Viivitus 31,76 / 352,70 / 800,11 ms: tootja mõõtmine, üks
  RTX PRO 6000, batch 1, 243 päringut.
- JevBench 91,0 (31B): Dbggr sõltumatu tabel, kontrollitud
  18.12.2026; 12B arvu ei leitud.
- Võrdlustabel Sage/Gemini/Jev/Microsoft/Luna: InternLM-i
  avaldatud tabel, Public Decision Index 0.3, 110 087 päringut;
  Boole-4B kaart nimetab 140 178 päringut — nimetaja lahtine.

## 6. Allikad

- https://huggingface.co/listeningpost/LP-Decision-12B
- https://listeningpost.ai/
- https://listeningpost.ai/how-it-works.html
- https://savrn.com/models/lp-decision-12b
- https://dbggr.dev/models/lp-decision-31b/
- https://huggingface.co/Mapika/decider-12b/blob/09e9e3387fa42fed740233be2290385d18a6044d/README.md
- https://github.com/InternLM/Intern-Decision
- https://huggingface.co/wshobson/Boole-4B
- https://upcurrent.dev/daily/2026-12-20.html

## 7. Järjekorda lisatud

692. LP-Decision eesti mõõtmine teema 171 protokolliga ja
flipped-LoRA taastamise mõõtmine: System 2 versus algne
Gemma 4 12B-it mõtlemine samadel ülesannetel, rank-64
kärpimise hind (pakist 204).
693. Speed-locked skoori register: millised otsustusmudelid
avaldavad raw ja kiiruse lukuga skoori, kas lukk on ühine;
Public Decision Index 0.3 nimetaja 110 087 versus 140 178
selgitus algallikast (pakist 204).
694. Google SpannerCG ja Xmax X2.2 kaardid algallikatest:
koodiagendi tokenisääst ja reaalaja video 3 USD/h, keeled ja
eesti katse (20.12.2026 uudised, pakist 204).
