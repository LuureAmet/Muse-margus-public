# Pakk 91 — CodonFM, ESM3 98B ja Chronos-3: token otsustab, juurdepääs otsustab, mõõdupuu otsustab

Kuupäev: 2026-12-16 16:12 EET. Teema 71 järjekorrast (pakist 25):
CodonFM RNA kaart, ESM3 98B API tingimused, Chronos-3 sõltumatu
GIFT-Eval kordus. Uudiste kontroll 16.12: uued release'id (Seedance 2.6,
Seed 2.2 Turbo, Lyria 4, Loyal 6GB, Seed-World, Ora, openpilot 1.0,
Nano Banana 3) on juba järjekorras teemadena 209, 270–272, 279–280,
287–289, 297–298; uut kaardistamata keelemudelit ei leitud.

Kolm mudelit, kolm eri "keelt": koodonid, aminohapped koos struktuuri
ja funktsiooniga, aegread koos tekstiga. Ühine õppetund: mida token
ära viskab, seda mudel ei näe; kes kaalud kätte saab, otsustab
kasutuse; ja "esimene koht" sõltub sellest, milline tabel lahti on.

## 1. CodonFM — sünonüüm ei ole vaikne

**Fakt:** NVIDIA CodonFM on avatud RNA alusmudelite perekond, mis loeb
valgukoodivaid järjestusi koodoni (kolme nukleotiidi) kaupa, mitte
aminohappe kaupa. Kaks 5B checkpointi ilmusid 01.12.2026 (HF kaardi
crawl 01.12 18:25 UTC): `CodonFM-Encodon-5B-v1` juhusliku maskeerimisega
ja `CodonFM-Encodon-5B-CDWT-v1` koodoni sagedusega kaalutud
maskeerimisega (haruldane koodon peidetakse sagedamini). Mõlemad
4,85B parameetrit, 24 kihti, peidetud laius 4096, 32 pead, RoPE,
kontekst 2048 tokenit ehk maksimaalselt 2046 koodonit. Varasemad
80M/600M/1B checkpointid oktoobrist 2025. Treening: üle 130M
koodiva järjestuse, üle 22 000 liigi; inimesele mõjuvaid patogeenide
järjestusi treeningust välja jäetud. Kood Apache-2.0, kaalud NVIDIA
Open Model License, ärikasutus lubatud. FP32 checkpoint 19,4 GB,
vajab 40 GB GPU-d.

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| Encodon-80M | NVIDIA | USA | 2025-10 | 76,8M | avatud kaalud, NVIDIA Open Model | prototüüp, fine-tune |
| Encodon-600M | NVIDIA | USA | 2025-10 | 609M | sama | fine-tune |
| Encodon-1B / Cdwt-1B | NVIDIA | USA | 2025-10 | 911M | sama | embeddingud, variantide skoor |
| Encodon-5B | NVIDIA | USA | 2026-12-01 | 4,85B | sama | mRNA disain, ekspressioon, somaatilised variandid |
| Encodon-5B-CDWT | NVIDIA | USA | 2026-12-01 | 4,85B | sama | iduliini (germline) variandid, ClinVar |

**Fakt:** Miks koodon: sama aminohappe eri koodonid ei ole
vahetatavad — need mõjutavad RNA voltumist, ribosoomi kiirust,
stabiilsust ja valgu voltumist. Aminohappe tokeniga mudel (ESM-2
tüüp) seda kihti ei esita üldse. CodonFM väljund on iga positsiooni
koodoni tõenäosused, variandi log-tõenäosuste suhe ja 4096-mõõtmeline
[CLS] embedding. Piirangud kaardil ausalt: ainult koodiv järjestus,
UTR-id, intronid ja mittekodeeriv RNA väljas; üle 2046 koodoni
lõigatakse; tõenäosuste suhe ei ütle, kas ekspressioon tõuseb või
langeb; uurimissignaal, mitte kliiniline otsus.

**Fakt (tootja mõõtmine, graafikutelt loetud, seega ligikaudne):**
129 384 ClinVar sünonüümse variandi peal 5B-CDWT AUROC umbes 0,67
versus tugevaim avaldatud võrdlus umbes 0,61 ja tavaline 5B umbes
0,65. Külmutatud 5B embeddingute peal random forest ilma fine-tune'ita:
translatsiooni tõhusus Spearman umbes 0,72 (3819 ribosoomi
profileerimise andmestikku, üle 140 inimese ja hiire rakutüübi),
mRFP ekspressioon umbes 0,73 (1459 sünonüümset CDS varianti).
Märglaboris Arc Institute'i ja Ansa Bioga: CodonFM juhitud disain
tõstis A549 rakkudes GFP ekspressiooni peaaegu 4x ja lutsiferaasi 2x
metsiktüübi vastu, aminohappejärjestust muutmata.

**Tõenäoline:** 0,67 AUROC on suhteline võit, mitte absoluutne
kasutatavus: üksi kliiniliseks triaažiks nõrk, nagu kaardi enda
hoiatus ütleb. Märglabori 4x on kahe konstrukti tulemus ühes
rakuliinis; üldistus teistele järjestustele on mõõtmata. NVIDIA
avaldab tulemused graafikute, mitte tabelitena — registrisse läheb
"graafikult loetud, ligikaudne" iga numbri juurde, nagu pakis 87
rerankingu tokenisäästu juures.

**Teooria:** Tokeniseerimine on siin sama otsus nagu eesti keele
tokenizeri maks pakis 38: kes tükeldab aminohappe kaupa, viskab
sünonüümi info ära enne treeningut ja ükski skaala seda tagasi ei
too. CodonFM näitab vastupidist valikut: väiksem sõnavara (69
tokenit), täpsem ühik, ja maskeerimise kaalumine haruldaste
koodonite kasuks on otsene analoog eesti käändevormide
üleskaalumisele treeningus.

## 2. ESM3 98B — suurim mudel, kõige kitsam uks

**Fakt:** ESM3 (EvolutionaryScale, nüüd Biohub) on multimodaalne
generatiivne valgumudel: järjestus, struktuur ja funktsioon ühes
mudelis, maskeeritud tokenite iteratiivne täitmine. Kolm skaalat:
1,4B, 7B ja 98B. 98B treeniti tootja andmetel 1,07e24 FLOP-iga,
2,78 miljardil valgul, 771 miljardil unikaalsel tokenil, kontekst
2048. Paber Science'is jaanuaris 2025; mudel ise märtsist 2024
(`esm3-large-2024-03`).

**Fakt (juurdepääs 16.12.2026, Biohubi enda FAQ):** ESM3-open 1,4B
kaalud ja kood MIT litsentsiga GitHubis ja Hugging Face'il, kohalik
jooks. Kõik muud ESM3 variandid, sealhulgas 7B ja 98B, ainult API
kaudu ja ainult taotluse vormiga: projekti kirjeldus ja soovitud
mudel. API ise nõuab tasuta kontot ja tokenit; platvormi sirvimine
kontot ei nõua. Forge (forge.evolutionaryscale.ai) on sulandunud
Biohub.ai-sse, kontod ja tokenid üle kantud, SDK klassid kannavad
endiselt Forge nime, aga endpoint on biohub.ai. Hinda Biohubi
avalikes dokumentides ei ole: krediidid ja limiidid on konto sees,
"apply for additional credits" on ainus avalik lause. Biohub ei
garanteeri, kui kaua konkreetne mudel API-s elab; pensionist
lubatakse ette teatada. Kaitsepiirded: kontrollitud patogeenide ja
toksiinide märksõnad ja järjestused piiratud, piiranguteta
juurdepääs eraldi vormiga.

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| ESM3-open | EvolutionaryScale / Biohub | USA | 2024 | 1,4B | kaalud MIT, kohalik + API | valgu disain, inverse folding |
| ESM3 7B | sama | USA | 2024 | 7,7B | ainult API, taotlusvorm | sama, suurem skaala |
| ESM3 98B | sama | USA | 2024 | 98B | ainult API, taotlusvorm, hind avaldamata | sama, lipulaev |

**Tõenäoline:** EvolutionaryScale'i liitumine Biohubiga 2025
muutis ärimudeli: varem Forge API kommerts- ja mittekommertskihtidega,
AWS SageMaker/Bedrock ja NVIDIA BioNeMo jaotus; nüüd mittetulunduslik
platvorm, tasuta konto, krediidid ja taotlusvärav suurtele mudelitele.
Vana dokumentatsiooni hinnakihid ei kehti enam; registris on õige
rida "hind avaldamata, taotlus + krediidid", mitte vana Forge'i
hinnakiri.

**Teooria:** ESM3 ja CodonFM on sama perekonna kaks vastust
juurdepääsule: NVIDIA paneb 4,85B kaalud välja ärikasutusega,
Biohub hoiab 98B ja 7B taotluse taga ja annab 1,4B MIT-ina. Avatuse
redelil (pakk 32) on CodonFM aste "kaalud + äri", ESM3 98B aste
"API taotlusega, hind teadmata" — sama aste nagu Ergo ja MiniMax M4
kaalulubaduste auditis pakis 51. Suurim number ei ole kõige
kasutatavam mudel; 1,4B avatud ja 4,85B avatud teevad rohkem tööd
kui 98B värava taga, kuni värav avaneb.

## 3. Chronos-3 ja GIFT-Eval — "esimene" sõltub tabelist

**Fakt:** Amazon Chronos-3 (04.12.2026) on aegrea alusmudelite
perekond viies suuruses 25M–1,5B, Apache 2.0 avatud kaalud,
encoder-only Transformer, seeria tükeldatakse patšideks, kvantiilid
103 taset (0,001–0,999) ühe läbimisega, mitte autoregressiivselt.
Kontekst 32 768 (Chronos-2 8192). Uus omadus: tekstiga juhtimine —
LLM tõlgib vaba teksti piiratud mallilausete sõnavarasse, külmutatud
Qwen3-Embedding-0,6B teeb neist prefix-tokenid, binaarsed
sündmusemarkerid näitavad ajapunkte. Dokumenteeritud tee kasutab
Claude'i Amazon Bedrockis ja nõuab AWS tunnuseid; teksti encoder
laaditakse esimesel kasutusel (0,6B, 1,2 GB). Fine-tuning veel
puudub ("coming soon"), Chronos-2-l oli.

**Fakt (tootja mõõtmine, mudelikaart):** tõenäosuslik oskus
Seasonal Naive vastu, kõrgem parem: Large fev-bench 53,5,
GIFT-Eval 56,9, TIME 48,5; Base 53,1/56,4/48,4; Tiny 49,9/53,8/46,3;
Chronos-2 47,3/51,5/44,4. Ka kõige väiksem Chronos-3 võidab
Chronos-2 kõigil kolmel. Amazon Science'i lause on täpne:
"ranks first ... outperforming the other forecasting models we
evaluated" — esimene hinnatud mudelite seas. Saastumise avaldus
kaardil: fev-bench ja TIME seeriad treeningust eemaldatud (train +
test), GIFT-Eval puhul mõne andmestiku train-osa sees, test-osa
väljas, seega GIFT-Eval mõistes "pretrained", mitte zero-shot,
testileket ei ole. Treeningu lõikepunkt 2025-01-15.

**Fakt (sõltumatu tabel, loetud 16.12.2026):** GIFT-Eval ametliku
edetabeli peegel Benchmark Almanacis: 196 kirjet, Chronos-3 Large
9. kohal skooriga 32,6, Base 12. (34,7), Small 14. (36,6), Mini
31. (48,7), Tiny 54. (65,0), Chronos-2 92. (89,6); tipus
RegLab-AH-3 20,5, TS-Evolve-v2 20,7, Albert 24,0. Kõigil
Chronos-3 kirjetel "Test Leak: No". Skoor on edetabeli oma mõõt
(madalam parem), mitte Amazoni oskusprotsent; kaks arvu ei ole
sama asi ja neid ei tohi ühte ritta panna.

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | GIFT-Eval (tootja oskus %) | GIFT-Eval edetabel 16.12 |
|---|---|---|---|---|---|---|---|
| Chronos-3 Tiny | Amazon | USA | 2026 | 25M | Apache 2.0 | 53,8 | 54. / 65,0 |
| Chronos-3 Mini | Amazon | USA | 2026 | 46M | Apache 2.0 | 54,9 | 31. / 48,7 |
| Chronos-3 Small | Amazon | USA | 2026 | 156M | Apache 2.0 | 55,9 | 14. / 36,6 |
| Chronos-3 Base | Amazon | USA | 2026 | 473M | Apache 2.0 | 56,4 | 12. / 34,7 |
| Chronos-3 Large | Amazon | USA | 2026 | 1,5B | Apache 2.0 | 56,9 | 9. / 32,6 |
| Chronos-2 | Amazon | USA | 2025 | 120M | Apache 2.0 | 51,5 | 92. / 89,6 |

Loendusmeetod: edetabeli kirjed 196, loetud 16.12.2026 peeglist,
iga kirje parim seadistus; kirjed on mudelid, agendisüsteemid ja
fine-tune'id koos, mitte ainult baasmudelid. Seega "9/196" ei ole
"9. mudel maailmas", vaid 9. kirje selles tabelis sellel kuupäeval.

**Fakt (teksti juhtimise hind, tootja):** fev-text uuel
mõõdupuul tekstikontekst vähendas prognoosiviga keskmiselt umbes
30%. Opus 5.5 tõlkijana: Chronos-3 oskus 59,1, Opus 5.5 prognoosi
parandajana 62,1, Opus 5.5 otse 61,7; kiirus umbes 12x (alla 10 s
versus umbes 100 s prognoosi kohta), hind umbes 27 USD versus
1120 USD 1000 prognoosi kohta Bedrocki hinnaga. Spetsialist +
tõlkija on 2–3 punkti nõrgem ja umbes 41x odavam kui üldmudel
üksi — sama kuju nagu otsustusmudelite majandus pakis 36 ja
hind lahenduse kohta pakis 40.

**Teooria:** Chronos-3 ei ole "GIFT-Eval esimene", ta on esimene
Amazoni valitud võrdluses ja 9. avalikus tabelis, kus tipus on
agendi- ja evolutsioonisüsteemid (RegLab-AH-3, TS-Evolve), mitte
puhtad alusmudelid. See on sama muster nagu Terminal-Bench ruuter
tipus pakis 68: tabel, kus süsteemid ja mudelid segamini, mõõdab
süsteemi, mitte mudelit. Registri väli: "edetabeli kirje liik"
(mudel / süsteem / agent) iga koha juurde.

## 4. Ühendus atlasesse

- Tokeni valik kui info säilitamine: CodonFM koodon versus
  aminohappe, eesti tokenizeri maks (pakk 38), Semantic ID
  kokkupõrked (pakk 77, teema 247).
- Avatuse redel: CodonFM kaalud ärikasutusega, ESM3 98B taotlusega
  API hind avaldamata, Chronos-3 Apache 2.0 aga tekstitee Bedrocki
  kaudu — avatud mudel, suletud lisakiht, nagu Copiloti varjatud
  mudelid pakis 70.
- Mõõdupuu omanik: fev-bench ja fev-text Amazoni enda, GIFT-Eval
  Salesforce'i; tootja tabel versus avalik tabel, nagu benchmarkide
  saastumine pakis 30.

## Allikad

- CodonFM mudelikaart: https://huggingface.co/nvidia/CodonFM-Encodon-5B-v1
- Biohub FAQ (ESM3 juurdepääs, Forge üleminek): https://docs.biohub.ai/learn/faq
- Biohub Protein Models API: https://docs.biohub.ai/api/protein/models/overview
- Amazon Science Chronos-3: https://www.amazon.science/blog/introducing-chronos-3-steering-forecasts-with-natural-language
- Chronos-3 mudelikaart: https://hf.92ac.cn/amazon/chronos-3-base
- GIFT-Eval edetabeli peegel, loetud 16.12.2026: https://www.benchmarkalmanac.com/benchmarks/gift-eval/
- Uudiste kontroll 16.12.2026: https://agipulse.org/digest/2026-12-16?lang=en

## Järjekorda lisatud

304. CodonFM sõltumatu kordus: 5B-CDWT ClinVar AUROC graafiku
asemel tabelina, 80M/600M/1B/5B skaala kõver samal protokollil,
UTR-kihi lisamise katsed teistelt tiimidelt (pakist 91).
305. ESM3 98B taotlusvärava praktika: kes saab, kui kaua võtab,
krediitide hind konto sees, kas 7B/98B kaalud kunagi avanevad;
ESMC 6B võrdlus ESM3-openiga samal ülesandel (pakist 91).
306. GIFT-Eval tipu süsteemid: RegLab-AH-3, TS-Evolve-v2 ja Albert
kaardid algallikatest — mudel, agent või evolutsioon, hind
prognoosi kohta, Chronos-3 tekstitee sama tabelisse (pakist 91).
