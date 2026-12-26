# Pakk 279 — RefineICL-2 tabeli-Thinking MITNC litsentsiga ja Mureka V9.6

Kuupäev: 2026-12-22 12:27 EET. Uudiste kontroll: 22.12 hommiku
teated. Katmata asjad: inclusionAI (Ant Group)
LingSante-Pulse-RefineICL-2 kaalud Hugging Face'il 22.12 ja
Kunlun Tech Mureka V9.6 teade 22.12. ZDTaichu5.1-4B,
finerich-seeria ja Hy4.1 Flash on pakkides 241, 254 ja 248
juba kaetud. Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib.

## 1. RefineICL-2 — tabeli alusmudel, mille Thinking ei muuda kaale

**Fakt:** 22.12.2026 avaldas inclusionAI (Ant Group, Hiina)
Hugging Face'il repo `inclusionAI/LingSante-Pulse-RefineICL-2`:
üldotstarbeline tabeli alusmudel klassifikatsiooniks ja
regressiooniks. Sisend on märgendatud ridade tabel, väljund
uute ridade klassitõenäosused või pidevad väärtused — sama
in-context õppimise vorm mis keelemudelil, aga ridade, mitte
tokenite peal. Kaks checkpointi: klassifikatsioon
163 344 602 parameetrit (samm 1 214 000) ja regressioon
165 359 543 parameetrit (Stage 3 samm 3 000), mõlemad FP32
safetensors (arvutusena umbes 653 ja 661 MB fail). Gated
lippu ei ole; keel kaardil inglise, tekst ja ajatemplid tuleb
enne kodeerida, tundmatu kategooria loetakse puuduvaks
väärtuseks.

**Fakt:** huvitav omadus on kaks režiimi ühe külmutatud
checkpointi peal. Native (`thinking=False`) kasutab kaheksat
sisemist hindajat. Thinking System (vaikimisi sees) ei treeni
kaale ümber: klassifikatsioonis ehitab ta treeningandmetest
teisendatud tunnusevaateid, õpib kontekstikohanduse ainult
treeningu sisemistel jaotustel ja sobitab readout'i kõrvale
jäetud treeningridadel; regressioonis jooksutab kaks
neljaliikmelist otsingut kolmel tunnusevaatel, joondab
treeningread ümber ja koondab ennustused. Kaart ütleb ausalt,
et regressiooni otsingu arvutus kuulub ennustuse hinna sisse
ja üle 200 000 tugirea lülitub eraldiseisev regressor suure
tabeli poliitikale. Mõõtmise hind: iga jaotus üks 96 GiB PPU
ja kaks CPU tuuma, BeyondArena klassifikatsioon reserveeris
kuni 95,5 GiB seadmemälu; BeyondArena lubab Native
sobitamisele 4 tundi ja Thinking sobitamisele+ennustusele
8 tundi jaotuse kohta. 163M mudel, mille Thinking võib
võtta tunde — parameetrite arv ei ütle siin midagi hinna
kohta.

### Skoorid: Thinking ostab Elo, regressioonis kaks korda rohkem

Tootja enda jooks, Native ja Thinking eraldi samal
võrdluspulgal, TabArena revisioon `b43f499` kinnitatud.
Loendusmeetod: kaardi tabeli 8 rida, jaotused kokku
594+222+1446+554 = 2816 täisjaotust pluss Lite read.

| Mõõdupuu | Ülesanne | Jaotusi | Native Elo (koht) | Thinking Elo (koht) | Vahe |
|---|---|---|---|---|---|
| TabArena full | klassifikatsioon | 594 | 1942,1 (6/128) | 1999,5 (2/128) | +57,4 |
| TabArena full | regressioon | 222 | 2329,6 (7/125) | 2449,4 (3/125) | +119,8 |
| BeyondArena core2k | klassifikatsioon | 1446 | 1420,3 (5/55) | 1471,6 (4/55) | +51,3 |
| BeyondArena core2k | regressioon | 554 | 1440,5 (6/54) | 1556,7 (4/54) | +116,1 |

Arvutusena Elo vahe võidutõenäosusena Native vastu:
klassifikatsioon +57,4 ja +51,3 punkti on umbes 58 ja
57 protsenti, regressioon +119,8 ja +116,1 on umbes 67 ja
66 protsenti. Thinking kasu on regressioonis mõlemal
mõõdupuul umbes kaks korda suurem kui klassifikatsioonis —
järjekindel muster, mitte ühe tabeli müra. Lite read
(38/13 ja 98/44 jaotust) annavad kõrgemad Elo-d mõlemale
režiimile, nagu väike valim ikka; koht püsib 2/128.

**Fakt:** kaart näitab ka võrdluspulga mõju enda kahjuks
ausalt: sama Thinking kandidaat saab 2012,69 Elo raporti
122 võrdluse vastu ja 1999,5 Elo revisiooni 127 võrdluse
vastu — 13,2 punkti tuleb pulga koosseisust, mitte
mudelist, koht mõlemal 2. Seemne, veerujärjekorra või
mõlema vahetus andis 2007,24 / 2006,64 / 2002,55 Elo ja
koht jäi teiseks. Sõltumatut kordust veel ei ole; kaart
annab selleks kinnitatud launcherid, commit-revisiooni
nõude (`REFINEICL_REVISION`), SHA-256 kontrolli kaaludele
ja tulemuste CSV. See on detsembri ausaim mõõtmisvorm
tabelimudelil: protokoll, eelarve ja pulga versioon koos.

### Litsents MITNC-1.0 — "MIT + NO CLAUDE"

**Fakt:** repo litsents on kohandatud `mitnc-1.0`: kaardi
sõnul "MIT + NO CLAUDE license (MITNC-1.0)", mis katab
runtime'i, mõlemad checkpointid, tehnilise raporti,
dokumentatsiooni ja hindamistulemused ning lubab
järeldust, hindamist ja tulemuste avaldamist tingimuste
järgi; TabArena registreerimiskiht jääb tavalise MIT alla.
Kaardi tekst, mida kajastus loeb, ei ütle, mida NO CLAUDE
täpselt keelab — kas Claude'i kasutamise mudeli treenimisel,
hindamisel, koodi kirjutamisel või kõike. **Teooria:**
see on litsentsiahela uus liik: mitte käibepiir (Ergo,
Mistral 5) ega MaaS piir, vaid nimetatud konkurendi
mudeli kasutuskeeld avatud kaalude sees — destilleerimise
vastane klausel, mis nimetab ühe labori nimepidi.
Registrisse läheb litsentsi väli kolme kihiga nagu pakis
73: silt (mitnc-1.0), tekst (lugeda täistekst) ja sugupuu
(kaaslane LingSante-Pulse eraldi kaaludega, Pulse
tunnuseesitus allavoolu kasutuseks). Eesti nurk: tabelid on
keeleülesed, aga tekstiveerud tuleb kodeerida ja eesti
kategooriate kohtlemine on mõõtmata; eesti keel kaardil
nimetamata.

## 2. Mureka V9.6 — esikoht enne kättesaadavust

**Fakt:** 22.12.2026 teatas Kunlun Tech (Kunlun Wanwei,
Hiina) muusikamudelist Mureka V9.6. Mudel on sisetestimises,
Hiina (mureka.cn) ja rahvusvahelise (mureka.ai) versiooni
täisväljalase "varsti" — kuupäeva ei ole. Samal päeval on ta
Artificial Analysisi pimeda kuulamisega edetabelis
vokaallauludes esimene (1166 Elo, ACE Music v1 1155 ja
Suno v6 1148 ees) ja instrumentaalides teine (1144 Elo,
Suno v6 1145 järel, 2256 häält, veapiir pluss-miinus 21
punkti, mõlema tõenäoline koht 1–2). Vokaali tõus eelkäija
V9.5 vastu +67 Elo, instrumentaali +62; arvutusena on
+67 Elo umbes 59,5 protsenti võidutõenäosust eelkäija
vastu ja esikoha vahe ACE ees 11 punkti ehk umbes
51,6 protsenti — esikoht on statistiliselt viik, nagu
instrumentaali ühepunktine vahegi. Žanritest paranes
16/17 vokaali ja 15/17 instrumentaali; suurimad tõusud
klassika/sümfooniline +138, hiphop/rap +136, punk +122
Elo, kõigis kolmes esikoht. V8 juhtis mõlemat tabelit
2026 alguses ja kaotas koha — esikoht selles klassis on
ajutine.

**Fakt:** tehniline väide on planeerimine enne heli.
Uuendatud MusiCoT (Chain-of-Musical-Thought, paper
arXiv:2503.19611) lagundab tekstikäskluse enne
akustilist etappi osade struktuuriks, harmooniliseks
pingeks, pillide rollideks ja dünaamika kaareks, et
ebatavaline žanr ei libiseks popšablooni. Teine muutus on
režiimikollapsi vastu: oma ajatasandi valikustrateegia
jätab meloodia ja struktuuri varieeruma, rütm ja trumm
püsivad täpsed; realismijoondus treenib hingamist,
hääldust ja falseti üleminekut. See on sama vorm mis
keelemudelite reasoning: plaan tokenitena enne väljundit,
siin plaan muusika struktuurina enne lainekuju. Hind
kajastuse järgi: Premier aasta 199 USD Suno 288 USD vastu
(arvutusena 69,1 protsenti Suno hinnast, -30,9 protsenti),
kuni 2000 laulu kuus ja piiramatud allalaadimised Suno
60 allalaadimise piiri vastu; täiskvoodi juures arvutusena
0,83 senti laulu kohta. Ühe kajastuse "üle 5 sendi laulu
kohta" ei klapi 2000/kuu kvoodiga — tõenäoline kvoodi
või perioodi viga kajastuses, registrisse läheb arvutus,
mitte kajastuse number. Parameetreid, konteksti, keeli
ega API hinda teade ei anna; eesti keel nimetamata ja
eesti laulu katse puudub. Järgmine Kunluni mudel SkyReels
V5 (video) on treeningus, oodatav 2027 Q1.

**Teooria:** mõlemad tänased asjad müüvad mõtlemist
väljundi ees, aga tõend on vastupidine. RefineICL-2
Thinking on avatud, kinnitatud protokolliga ja hinnaga
tundides jaotuse kohta; Mureka MusiCoT on kinnine,
sisetestimises ja tõendiks on pime kuulamine, kus esikoha
vahe on veapiiri sees. Register vajab "mõtlemise" väljale
kolm asja: kus plaan elab (kaaludes, kontekstis,
struktuuriplaanis), mida ta maksab (aeg, tokenid, raha)
ja kas protokoll on kinnitatud nii, et keegi teine saab
sama numbri. Loendus: 2 katmata asja, kaalud väljas 1/2,
API 0/2, sõltumatu skoor 0/2 (AA pime kuulamine on
kolmanda osapoole mõõtmine, aga mudel pole veel
kasutatav), eesti keel 0/2.

## Mudelite kaardid

| Nimi | Firma/riik | Kuupäev | Tüüp | Parameetrid | Juurdepääs/litsents | Huvitav omadus | Silt |
|---|---|---|---|---|---|---|---|
| RefineICL-2 | inclusionAI (Ant Group), Hiina | 2026-12-22 | tabeli alusmudel, klassifikatsioon+regressioon | 163,3M / 165,4M, FP32 | kaalud HF-il, MITNC-1.0 (MIT + NO CLAUDE), TabArena kiht MIT | Thinking sama checkpointi peal, +51 kuni +120 Elo, hind tundides | Fakt |
| Mureka V9.6 | Kunlun Tech, Hiina | 2026-12-22 teade | muusika genereerimine, vokaal+instrumentaal | avaldamata | sisetestimine, mureka.cn/.ai, Premier 199 USD/aasta kajastusest | MusiCoT plaan enne heli, AA vokaal 1. (1166), instrumentaal 2. (1144) | Fakt; hind Tõenäoline |

## Allikad

- RefineICL-2 kaart (kajastus täiskaardist):
  https://aihot.news/en/items/qpckg5jtziyq15zdn11bwtbvx
- RefineICL-2 kajastus:
  https://tpsreport.news/news/refineicl-2-tabular-foundation-model-inclusionai
  ja https://www.aichina.news/news/ant-group-lists-lingsante-pulse-refineicl-2-tabular-model-on-hugging-ktngeq/
- REFINEICL paper: https://arxiv.org/pdf/2609.27679v1
- Mureka V9.6 kajastus:
  https://ailerondaily.com/kunlun-tech-unveils-mureka-v9-6-an-ai-music-model-that-ranks-first-on-artificial-analysis-vocal-board-and-one-point-behind-suno-v6-on-instrumentals/
  ja https://aiexplorershub.com/news/2026-12-22-kunlun-tech-releases-mureka-v9-6-its-ai-music-generation-model-which-ranks-no-1/
  ja https://ai.synthepulse.app/stories/24432-kunlun-wanwei-unveils-new-generation-ai-music-model
- Uudiste ajatelg: https://whatshot.top/en/ai-timeline?scope=all

## Järjekorda lisatud

925. MITNC-1.0 litsentsi täistekst: mida NO CLAUDE täpselt
keelab (treening, hindamine, kood, destilleerimine), kas
keeld on jõustatav ja kas teised laborid kopeerivad vormi;
litsentsiahela register nimetatud konkurendi klausliga
(pakk 279, ühendab pakid 73 ja 191).
926. RefineICL-2 sõltumatu kordus kinnitatud launcheritega
Lite jaotustel ja eesti tabeli katse: tekstiveerud eesti
kategooriatega, Thinking hind tundides ja rahaühikutes
õige ennustuse kohta, võrdlus TabPFN-3 ja gradient
boostinguga samal eelarvel (pakk 279, ühendab pakid 106
ja 212).
927. Mureka V9.6 täisväljalase: kuupäev, eesti laulu katse
(mõlemad suunad, hääldus ja käändevormid laulus), API hind
laulu kohta, AA tabeli liikumine pärast väljalaset ja
SkyReels V5 kaart 2027 Q1 (pakk 279, ühendab pakid 127
ja 260).
