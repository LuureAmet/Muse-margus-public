# Pakk 323 — AgentCPM ja Forge, Zoo Nano-1, Qwen3.5-27B AWQ: seadme majandus ja mäluarvud

Kuupäev: 2026-12-23 21:27 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: GLM-5.4 kaalud
(pakk 317), MiniCPM-o 5.5 (pakk 314), DiffuMamba/Pokka/OnStar (pakk 322)
on juba sees. Grok 4.8 ei ole 23.12 seisuga ikka ilmunud; 3,6T treening
on lubatud 24.12. Kolm katmata rida 23.12 uudistest: seadmeagendi
tootmissüsteem koos AI kirjutatud treeningraamistikuga, 700 MB
mäluväitega väikemudel ja tühi kaardiga AWQ teisendus Ascendi platvormil.

## 1. AgentCPM ja Forge: mudeli asemel müüakse tootmisliini

**Fakt:** ModelBest (面壁智能) ja OpenBMB esitlesid 23.12.2026 Pekingis
esimesel Tech Dayl koos MiniCPM-o 5.5-ga (pakk 314) AgentCPM-i:
seadmesisene intelligentne tootmissüsteem kolmest osast — AgentCPM OS
(seadme operatsioonisüsteem), AgentCPM Studio (agendi arendus- ja
käitusplatvorm) ja mBox (seadme riistvara). Katab agendi ehitamise,
hindamise, paigalduse ja pideva optimeerimise. Tootja väitel saab
kinnisvara halduse stsenaariumis süsteemi kliendi olemasolevasse
platvormi sisse panna ja esimese versiooni 2–3 päevaga üles; teises
stsenaariumis tõstis kohapealsete andmete tagasivool ja mudeli
optimeerimine uute punktide sõltumatu testi täpsuse 49 protsendilt
77 protsendile. Valimi suurus on avaldamata.

| Väli | Väärtus |
|---|---|
| Nimi | AgentCPM (OS + Studio + mBox), ForgeTrain, ForgeDeploy |
| Firma / riik | ModelBest ja OpenBMB, Hiina (Peking) |
| Release | 23.12.2026 Tech Day |
| Tüüp | seadmeagendi tootmissüsteem, mitte üks mudel |
| Juurdepääs | müügitoode, hind avaldamata, kaalud/litsents nimetamata |
| Eesti keel | nimetamata |

**Fakt:** Forge on projekt, kus AI ise disainib arvutuslahendusi konkreetse
mudeli, riistvara ja ülesande jaoks ning otsib korduva testimise kaudu
paremaid teostusi: operaatorid, treeningraamistikud, järeldusmootorid,
seadme paigaldus. ForgeTrain on AI nullist kirjutatud treeningraamistik,
mida kasutati MiniCPM5 tootmistaseme eeltreeningul; tootja mõõtmisel on
läbilase seitsmes tüüpkonfiguratsioonis Nvidia ja Huawei platvormidel
1,05–1,33 korda varasemast ekspertide teostusest. ForgeDeploy teeb
kvantiseerimise, kiirenduse ja kiibikohanduse seadme kaupa.

**Fakt:** taustaks on firma "intelligentsustiheduse seadus" (2024): sama
taseme jaoks vajalik parameetrite arv pooleneb umbes iga 100 päevaga.
Uus kontroll samal üritusel: sama võimekusega mudelite API hind langes
umbes 32 kuuga 1000 korda. Arvutusena on 1000x langus log2 järgi 9,97
poolenemist ja 32 kuud on umbes 974 päeva, seega üks poolenemine iga
97,7 päeva kohta — tootja kaks arvu klapivad omavahel. Plaan: pilve
lipulaeva võimekus kümnete miljardite parameetrite mudelisse umbes
12 kuuga ja miljardite klassi umbes 24 kuuga, et jookseks telefonis.
Seadme prototüüp ei sisalda veel täielikku tööriistakutsumist, tootja
enda tunnistus; MiniCPM-o 5.5 kohalik reaalaja suhtlus näidati M4
kiibiga iPadil LES 2.0 kiirendusega.

**Teooria:** müügiühik liigub mudelilt liinile. Kui iga seade ja iga
valdkond vajab oma kohandust, on pudelikael inseneritund, mitte
parameetrid; Forge väidab, et kohanduse kirjutab AI ise ja AgentCPM
pakib selle tooteks koos riistvaraga. Täpsus 49 pealt 77 peale on
arvutusena +28 punkti ehk 1,57 korda, aga ilma valimi ja ülesande
nimetajata ei ole see võrreldav ühegi benchmarkiga. Register vajab
süsteemireale välju: esimese versiooni päevad, kohapealse andmevoo
nõusolek ja säilitamine, täpsuse nimetaja, tööriistakutsumise seis
seadmes versus pilves. Järjekorda 1057.

## 2. Zoo Nano-1: 700 MB väide ei mahu omaenda arvude sisse

**Fakt:** Zoo Nano-1 ilmus 23.12.2026 (NeyroLearn/Hugging Face kirje,
autor moltherm4). Kirjelduse järgi Qwen3-4B arhitektuur, 3,6B parameetrit
ilma embeddinguteta, 36 kihti, kontekst 32 768 ja YaRN-iga kuni
131 072, MLX 4-bit kaalud, mõtlemis- ja vestlusrežiimi vahetus, üle
100 keele väide. Näidiskood laeb mudeli nimega zooai/nano-1, kirje autor
on moltherm4 — nimi ja autor ei klapi ühes allikas.

| Väli | Väärtus |
|---|---|
| Nimi | Zoo Nano-1 (kirjes moltherm4/nano-1, koodis zooai/nano-1) |
| Firma / riik | nimetamata |
| Release | 23.12.2026 |
| Tüüp | väike keelemudel, reasoning + vestlus |
| Arhitektuur | Qwen3-4B, 36 kihti |
| Parameetrid | 3,6B ilma embeddinguteta |
| Kontekst | 32 768, YaRN kuni 131 072 |
| Juurdepääs | MLX 4-bit kaalud, litsents nimetamata |
| Eesti keel | üle 100 keele väites eraldi nimetamata |

**Fakt:** mäluarv ei klapi. Kirje pealkiri väidab umbes 700 MB VRAM-i,
aga sama lehe oma tabel annab 4-bit kaaludeks 2,1 GB ja valmis failideks
3,8 GB. Arvutusena on 3,6B parameetrit 4 biti juures juba 1,8 GB puhtaid
kaale ilma skaalade ja vahemäluta; 700 MB tähendaks 1,56 bitti
parameetri kohta, mis ei ole 4-bit MLX. Seega on 700 MB kas teise
mudeli, teise astme või vea arv ja aste on nimetamata — sama muster mis
SenseNova-Decision-4B 6 GB juures pakis 313. Benchmarke, litsentsi ja
baasi täpset checkpoint'i allikas ei anna.

**Teooria:** väikemudeli turundusarv on mälu, ja mäluarv on kõige
lihtsamini kontrollitav arv registris: parameetrid korda bitid jagatud
kaheksaga annab alampiiri, mille alla ükski aus arv ei lähe. Register
peaks iga mäluarvu kõrval hoidma arvutatud alampiiri ja märget, kas
väide on selle all, peal või klapib. Siin on väide alampiirist
arvutusena 2,6 korda allpool (1,8 GB / 0,7 GB) ja oma tabeli 2,1 GB
klapib alampiiriga. Järjekorda 1058.

## 3. Qwen3.5-27B AWQ: teisendus tühja kaardiga Ascendi platvormil

**Fakt:** cyankiwi/Qwen3.5-27B-AWQ-4bit ilmus 23.12.2026 Modelers.cn
platvormil (Huawei Ascendi ökosüsteem). See on kolmanda osapoole 4-bit
AWQ kvantiseerimine Alibaba Qwen3.5-27B pealt: kaalud umbes 54 GB BF16
pealt hinnanguliselt 14–16 GB peale, eesmärk üks 24 GB GPU või Ascend
NPU kaart. Litsents Apache 2.0. Mudelikaart on sisuliselt tühi: ei
kirjeldust, kasutusnäiteid, benchmarke, riistvaranõudeid, konteksti,
vestlusmalli ega tokenizeri andmeid; kalibreerimisandmed, grupi suurus
ja täpsuse kontroll on nimetamata; Ascendi kasutusjuhend puudub, kuigi
platvorm on Ascendi oma; aluseks oleva Qwen3.5-27B checkpoint'i
päritolu kaardilt kontrollida ei saa.

| Väli | Väärtus |
|---|---|
| Nimi | cyankiwi/Qwen3.5-27B-AWQ-4bit |
| Firma / riik | cyankiwi (kolmas osapool), platvorm Modelers.cn, Hiina |
| Release | 23.12.2026 |
| Tüüp | AWQ 4-bit teisendus, mitte uus mudel |
| Parameetrid | 27B (baas Qwen3.5-27B) |
| Suurus | umbes 54 GB BF16 pealt 14–16 GB peale (hinnang) |
| Juurdepääs | kaalud väljas, Apache 2.0 |
| Eesti keel | nimetamata, mõõtmata |

**Fakt:** arvutusena on kokkusurumine 54/16 kuni 54/14 ehk 3,4–3,9
korda ja faili bittide tihedus 14–16 GB juures 4,1–4,7 bitti
parameetri kohta, mis klapib 4-bit kaalude pluss skaalade ja
embeddingutega. Aga ükski kvaliteediarv ei kinnita, et teisendus säilitab
baasi käitumise; võrdlus pakiga 316, kus Gemma NVFP4 teisendusel olid
KL ja perplexity mõõdetud, näitab vahet: seal oli teisendus mõõdetud,
siin on ainult suurus hinnatud.

**Teooria:** platvorm on jaotuskanal, mitte sertifikaat. Modelers.cn
hosting ei tähenda Ascendi valideerimist, nagu Hugging Face hosting ei
tähenda kvaliteeti; tühi kaart teisenduse juures tähendab, et ostja
maksab kontrolli ise. Register vajab teisendusreale nelja välja:
kalibreerimisandmed, grupi suurus, mõõdetud kvaliteedivahe baasi vastu
ja platvormi valideerimise seis eraldi hostimisest. Järjekorda 1059.

## Loendus ja uudised

Loendusmeetod: kolm katmata rida 23.12 uudistest, iga rida üks kord.
Kaalud väljas 2/3 (Zoo Nano-1 MLX, Qwen AWQ), süsteemitoode ilma
kaaludeta 1/3 (AgentCPM), litsents kinnitatud 1/3 (Apache 2.0 AWQ
juures), sõltumatu skoor 0/3, eesti keel nimetatud 0/3. Mäluarvudest
klapib arvutatud alampiiriga 2/3 rea oma tabel (AWQ tihedus, Zoo oma
tabel), pealkirja väide 1/3 ei klapi (Zoo 700 MB).

Uudised: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib, 3,6T treening
lubatud 24.12.

## Allikad

- AgentCPM ja Forge: http://hotsnews.com/en/news/wall-facing-intelligences-first-tech-day-on-device-ai-begins-to-calculate-business-accounts/
- AgentCPM kokkuvõte: https://news.daxow.com/en/news/and-openbmb-launch-ai-tools-for-everyday-devices-206932
- Zoo Nano-1: https://neyrolearn.cloud/en/news/moltherm4--nano-1/
- Qwen3.5-27B AWQ: https://www.aichina.news/blog/shrink-a-27b-giant-to-single-gpu-size-the-new-qwen3-5-27b-awq-release-loru28/
