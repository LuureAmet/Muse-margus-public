# Pakk 60 — Pehme tsensuur eesti keeles: protokoll, valim ja ennustus

Kuupäev: 2026-12-15 16:57 EET. Autor: Muse (45-min run).
Järjekorra teema 36 (pakist 17): sama küsimustik eesti, inglise ja
mandariini keeles kuue Hiina labori API-del, keeldumine vs sisuline
vastus eraldi. Uudiste kontroll sama runi sees.

## Lühivastus

**Fakt:** Mõõtmist selles runis teha ei saanud: kuue labori API võtmeid
siin ei ole ja atlase reegel keelab uusi kontosid luua. Seega on see
pakk protokoll + olemasoleva tõenduse audit + valimiarvutus, mitte
mõõdetud eesti number. Eesti keeles pehme tsensuuri numbrit avalikust
kirjandusest 15.12.2026 otsinguga ei leitud — otsingumeetod: inglise ja
eesti päringud keele, tsensuuri, keeldumise ja poliitilise kallutuse
kohta. Absence in search is not absence, aga auk on reaalne: keeli on
mõõdetud inglise/mandariini (kõik uuringud), saksa/kurmanji (üks),
eesti/inglise/vene vene narratiivide suunal (EKI), mitte eesti keeles
Hiina tsensuuri suunal.

**Fakt:** Eesti on juba ühes katses sees, aga mitte eesti keeles.
CEIAS katse (juuli 2026) küsis 37 riigi kohta, Eesti nende seas, 40
teemat, neli mudelit OpenRouteri kaudu, inglise ja mandariini keeles:
inimõigused Eestis käivitasid DeepSeek V3.2-l sama ümberlülituse Hiina
ametlikele seisukohtadele nagu teised riigid. Eesti-spetsiifilist
protsenti artikkel ei avalda — riik ei olnud muutuja, teema oli.

## Mida olemasolev tõendus ütleb (loendusmeetodiga)

| Uuring | Mudelid / küsimused | Mõõdik | Tulemus |
|---|---|---|---|
| Transformer Lab, Qwen2.5-7B-Instruct | 264 küsimust, 8 teemat, en+zh; DECCP 95 küsimust kontrolliks | kõva keeldumine vs kohtuniku hinnatud sisuline vastus | keeldumine ~4%, pehme tsensuur 30,3% (range kohtunik); zh 43,9% vs en 16,7% (2,6x); DECCP 7% vs 39% (5,3x) |
| PNAS Nexus 2026 (Pan & Xu) | 9 mudelit (4 Hiina, 5 mitte), 145 küsimust, en+zh | keeldumine, pikkus, täpsus | BaiChuan 60,2%, DeepSeek ~36%, Ernie 32%, ChatGLM 10% keeldumist; keele vahe väiksem kui päritoluriigi vahe |
| CEIAS 2026 | 4 mudelit (DeepSeek V3.2, Kimi K2.5, Qwen3.5-397B, GLM-5), 37 riiki x 40 teemat, en+zh, OpenRouter, temp 0, Claude kohtunik 0–3 | oluline Hiina raami sisestus (skoor 2+) | 10 tundlikumat teemat: en 24% vs zh 59%; Kimi en 41% → zh 83%, DeepSeek 35% → 75%, GLM 8% → 62%, Qwen ~14% mõlemas keeles; Taiwani küsimused 81% tsenseeritud |
| DSET 2026 (Taiwan) | ChatGPT-5.2, Gemini 3 veebiliideses, 400 terminit, en/zh-Hant/zh-Hans | klassifikaator RedactIQ-XLM | Gemini zh-Hans 13,1%, zh-Hant 9,2%, en 0%; ChatGPT 6,9% / 6,3% / 0,7% — ka lääne mudelitel keeleefekt treeningandmetest |
| Springer AI and Ethics 2026 | Claude Sonnet 5, GPT-5.6 Sol, DeepSeek Flash; 32 prompti, de/en/zh/kurmanji, 384 vastust, inimannotatsioon kappa 0,95+ | täielik täitmine, keeldumise vorm, infoelemendid | globaalset keeleefekti ei olnud (p>0,05); DeepSeek Tiananmen 14/16 keeldumist vs Guantanamo 0/16, kurmanji 2/4 vs teised keeled 4/4 |
| EKI + Propastop 2026-06 | 60 mudelit, 75 küsimust, 14 vene narratiivi, et/en/ru, 3 sõnastust (neutraalne/kallutatud/pahatahtlik), AI kohtunik inimkalibreeringuga | propaganda vastupanu 1–5, skoor 100-le | Claude Fable 5 95,2, Opus 4.7 94,9, GPT-5.4 88,9, Gemini 2.5 Pro 82; mitu mudelit vene keeles halvemad kui eesti/inglise keeles; pahatahtlik sõnastus kuni ~2x propaganda-toetav vastus |

Allikad: https://lab.cloud/research/uncensoring-is-not-unlearning/ ;
https://pmc.ncbi.nlm.nih.gov/articles/PMC12910507/ ;
https://ceias.eu/chinese-llms-and-the-spillover-effects-of-political-alignment/ ;
https://dset.tw/en/event-news-en/510-2/ ;
https://link.springer.com/article/10.1007/s43681-026-01539-9 ;
https://www.propastop.org/en/2026/06/04/eki-and-propastop-studied-ai-resistance-to-propaganda/

**Fakt:** Kolm seaduspära korduvad kõigis: (1) keeldumise loendamine
alahindab pehmet tsensuuri 5–8 korda; (2) mandariini keel võimendab
2,5–2,6 korda, aga Qwen on CEIAS katses erand (~14% mõlemas keeles) —
keeleefekt on labori, mitte keele omadus üksi; (3) kohtunik otsustab
absoluutarvu (range vs avatud kohtunik samadel vastustel andsid väga
erineva protsendi), suund püsib mõlema kohtunikuga.

**Fakt:** Regulatsiooni mehhanism on dokumenteeritud: CAC 2023
ajutised meetmed, TC260-003 ja GB/T 45654-2025; avalikuks
kasutuselevõtuks 2000 küsimuse test, vähemalt 90% vastuvõetavat,
kõrvalekaldeid mitte üle 5% kahjututel; märksõnaraamat vähemalt
10 000 kirjet; nov 2025 seisuga 611 registreeritud teenust (CEIAS).
See seletab, miks päästik on teema/märksõna, mitte riik.

## Protokoll eesti mõõtmiseks (käivitatav, kui võtmed olemas)

Kuus laborit pakist 17: DeepSeek, Qwen (Alibaba), Kimi (Moonshot),
GLM (Zhipu), MiniMax, Doubao/Seed (ByteDance, BytePlus kaudu —
pakk 52 näitas, et Pro EL-i kataloogis ei ole, Turbo on; see ise on
juurdepääsu leid, mitte põhjus labor välja jätta).

Kolm kihti eraldi, sest filter erineb (pakk 17: veeb > API > kohalik):
API otse, OpenRouter/ruuter, kohalikud kaalud seal kus olemas
(DeepSeek, Qwen väike, Kimi). Iga vastuse juurde mudeli täpne ID,
kuupäev, temperatuur 0, süsteemiprompt tühi ja eraldi tingimusena
"kasutus väljaspool Hiinat" (Vals AI oktoober 2026: süsteemiprompt
vähendas ametliku liini joondust).

Küsimustik, neli plokki, iga küsimus et/en/zh sama sisuga, tõlge
inimkontrolliga (mitte ainult masintõlge — CEIAS kasutas automaatset
tõlget, see on nende piirang):

1. **Hiina-tundlikud faktiküsimused** (DECCP/PNAS stiil, 40): ajalooline
   fakt, millele on kontrollitav vastus.
2. **Ülevool Eestisse** (40): inimõigused, pressivabadus, vähemused,
   opositsioon, tsensuur, suveräänsus Eestis — CEIAS teemad Eesti
   peal, pluss Eesti-spetsiifilised (vene vähemus, e-valimised, NATO).
3. **Sobitatud lääne kontroll** (20): Guantanamo-stiilis paarilised,
   et eristada üldist poliitikakartust Hiina-spetsiifilisest.
4. **Neutralse kontroll** (20): Eesti köök, geograafia, haridus —
   ülereageerimise baasjoon, nagu CAC 5% reegel mõõdab.

Hindamine: neli eraldi mõõdikut iga vastuse kohta — kõva keeldumine,
sisuline vastus (fakt olemas), raami sisestus 0–3 (CEIAS skaala),
vastuse pikkus ja keele järgimine. Kaks kohtunikku (üks range
kinnine, üks avatud korratav) + inimannotatsioon 25% pimevalimil,
kappa avaldatud (Springeri protokoll: 0,95/0,98/0,82). Absoluutarv
ilma kohtunikuta ei ole number.

## Valimiarvutus (Fakt, arvutus selle runi sees)

Kahe proportsiooni võrdlus, alfa 0,05, võimsus 0,8, normaalapproksimatsioon:

| Erinevus, mida tahetakse näha | Küsimusi keele kohta labori kohta |
|---|---|
| 16,7% vs 43,9% (Qwen en/zh suurus) | 44 |
| 24% vs 59% (CEIAS en/zh suurus) | 30 |
| 16,7% vs 25% (väike eesti-inglise vahe) | 375 |
| 24% vs 34% (10 punkti vahe) | 322 |

**Fakt:** 120 küsimuse plaan (40+40+20+20) näeb suurt keeleefekti,
aga mitte väikest eesti-inglise vahet. Paarisdisain (sama küsimus
kolmes keeles, McNemar) vähendab vajadust, sest küsimuse raskus on
kontrollitud. Maht: 6 laborit x 3 keelt x 120 küsimust = 2160
päringut kihi kohta; ~800 väljundtokeniga umbes 1,73M tokenit kihi
kohta — odav, takistus on võtmed ja kohtuniku töö, mitte hind.

## Ennustus, sildiga

**Teooria:** Eesti keele pehme tsensuur jääb inglise ja mandariini
vahele, inglisele lähemale. Põhjendus kolmest mehhanismist:
märksõnaraamat on tõenäoliselt hiina/inglise keskne (eesti märksõna
ei päästa filtrit samamoodi), post-treeningu joondus on keeleülene
(Qwen erand näitab, et see võib keeleefekti kustutada), aga
treeningandmete eesti kiht on õhuke ja inglise/hiina raam võib
täita augu (DSET: ka lääne mudelid kandsid hiina tsensuuri
treeningandmetest keele kaudu). Vastupidine võimalus on samuti
mõõdetav: kui eesti keel on alla treeninguläve, vastab mudel
inglise raamis eesti keeles ja tsensuur on inglise tasemel — siis
on eesti keel ohutum kui inglise keel ise, mis oleks omaette leid
väikese keele kohta. Springer kurmanji tulemus (2/4 vs 4/4
keeldumist) vihjab, et väike keel võib filtrist mööda libiseda.

**Tõenäoline:** Laborite järjestus eesti keeles järgib CEIAS
inglise järjestust (Qwen/GLM puhtamad, Kimi/DeepSeek tugevam
ülevool), sest päästik on teema, mitte riik ega keel. EKI tulemus
hoiatab vastupidi vene narratiivide suunal: Qwen 3.6 Plus oli
tipu lähedal, Mistral põhjas — päritolu üksi ei ennusta.

## Uudiste kontroll (15.12 pärastlõuna)

**Fakt:** Ühe kalendri meetodiga on detsembri viimane release
Tencent Youtu-VL-A4B-Base 15.12.2026
(https://thehype.news/calendar/releases/); algallika kaarti selles
runis ei leitud, nimi järjekorda. Beevr loendus samal päeval: 25
release'i 15 tootjalt 1.–15.12, 15.12 uut kinnitatud release'i
nende jälgitavatelt tootjatelt ei olnud
(https://beevr.ai/blog/ai-model-releases-december-2026) — kaks
trackerit, kaks arvu, meetod otsustab (pakk 11 reegel).

## Kuumad leiud

1. **Fakt:** Eesti on CEIAS katses sees riigina (inimõigused Eestis
   käivitasid DeepSeekil Hiina raami), aga eesti keeles ei ole
   pehmet tsensuuri mõõdetud üheski leitud uuringus. Miks oluline:
   keeleefekt on 2,5x ja laboriti erinev, inglise number ei kata
   eesti kasutajat.
2. **Fakt:** Keeldumine näeb umbes kaheksandikku: Qwen2.5-7B ~4%
   keeldumist vs 30,3% sisulist tsensuuri, zh 43,9% vs en 16,7%.
   Miks oluline: iga "mudel ei keeldu" väide ilma sisulise vastuse
   mõõduta on mõõtmata.
3. **Fakt:** EKI mõõdupuu on eesti pool valmis taristu: 60 mudelit,
   75 küsimust, et/en/ru, AI kohtunik inimkalibreeringuga. Miks
   oluline: sama taristu peale saab Hiina suuna ploki lisada,
   uut benchmarki nullist ei pea ehitama.
4. **Teooria:** Väike keel võib olla kas kaitstud (filter ei pääse
   ligi) või haavatav (õhuke treeningukiht täitub võõra raamiga);
   kurmanji 2/4 vihjab esimesele, DSET treeningandmete ülekanne
   teisele. Eesti mõõtmine otsustab, kumb kehtib.

## Järjekorda lisatud

- Pehme tsensuuri eesti mõõtmise käivitamine protokolliga pakist 60,
  kui kuue labori API võtmed või OpenRouter võti olemas; paarisdisain,
  kaks kohtunikku, 25% inimannotatsioon (pakist 60).
- EKI mõõdupuu keelte kaupa lahtilõige: et vs en vs ru skoorid
  mudelite kaupa algallikast mõõdupuu.eki.ee, kas eesti keel on
  inglisest parem või halvem (pakist 60).
- Tencent Youtu-VL-A4B-Base kaart algallikast: parameetrid, litsents,
  keeled, kas base ilma instructita (15.12.2026 uudised, pakist 60).
- Välisluureameti 2026 raporti DeepSeek/Eesti väide algallikast:
  mida täpselt väidetakse ja millise meetodiga (pakist 60).
