# Pakk 337 — Mureka-Synth noodist lauluks, Hy World 3 muudetav maailm, Pydanticu 264 mudeli register

Kuupäev: 2026-12-24 07:57 EET. Järjekorra teema 13 (värsked uudised).
Kolm rida, üks ühine joon: **väljund ei ole enam ainult tekst** —
noodileht muutub lauluks, lause muudetavaks 3D-maailmaks ja
mudelivalik ise saab registri koos hindade ja skooridega. Igal real
otsustab väärtuse see, mida saab pärast genereerimist veel muuta
või kontrollida.

## 1. Mureka-Synth — üks 1B mudel laulab ja mängib noodist

**Fakt:** Kunlun Tech / Mureka tehniline raport ilmus arXivis
01.12.2026 (2612.01613, 48 lk, 33 tabelit), uudistesse jõudis
24.12. Mureka-Synth on 1B parameetriga Diffusion Transformer
(DiT), mis treeniti conditional flow matchinguga VAE latentide
peal. Sisend ei ole tekstikäsk, vaid partituur: diskreetsed MIDI
noodid või pidev põhisageduse (F0) kontuur. Väljund on lauluhääl,
kõne või sooloinstrument — zero-shot, ehk uue laulja või pilli
tämber võetakse lühikesest näidisest ilma uuesti treenimata.

| Väli | Mureka-Synth | Märkus |
|---|---|---|
| Firma / riik | Kunlun Tech (Mureka) / Hiina | 33 autorit raportis |
| Parameetrid | 1B DiT + VAE | kaalud avaldamata |
| Sisend | MIDI noodid või F0 kontuur + tämbrinäidis | kaks vahetatavat helikõrguse režiimi |
| Väljund | laul, kõne, soolopill | üks mudel kolmele domeenile |
| Sammud | 20, destilleeritud variant 2 | destilleerimine kahe kriitikuga |
| Juurdepääs | raport + demod | kaalude/litsentsi teadet ei ole |
| Keeled katses | inglise + mandariini | eesti keel nimetamata |

**Fakt (autorite mõõtmised):** 92 kakskeelsel zero-shot laulul
(24 kuulajat) tämbrisarnasus 4,05, helikvaliteet 4,21, üldine MOS
4,14 SoulX-Singeri 3,17 / 3,54 / 3,45 vastu; ACE Studio
helikvaliteet 4,02 ja üldine 3,97. Sõnaveamäär inglise keeles
5,51 protsenti, mandariini silbiveamäär 1,74 protsenti. 60 nägemata
pilliklipil MOS 4,29–4,39 ja tämbrivastavus 100 protsenti.
Destilleeritud variant lõikab ühe GPU reaalajateguri 11,9 korda
0,0282 peale (30 s klippidel 0,0097) ja tõstab SingMOSi
4,2431 pealt 4,3152 peale.

Arvutused: reaalajategur 0,0282 tähendab arvutusena umbes
**35,5 korda kiiremat kui reaalajas**; 30 s klipp valmib
0,0097 x 30 = **0,29 sekundiga**. MOSi vahe SoulX-Singeri vastu
on üldises hinnangus 4,14 - 3,45 = **+0,69 punkti** viiepallisel
skaalal, ACE Studio vastu ainult +0,17. Sammude vähendamine
20 pealt 2 peale on 10 korda, aga kiirus kasvas 11,9 korda —
ülejäänu tuleb mujalt kui sammudest.

**Fakt (arhitektuur):** SingerDINO hoiab laulja identiteeti nelja
permutatsioonivaba slotiga ühe keskmistatud embeddingi asemel,
sest üks vektor keskmistab registrite (madal/kõrge hääl) tämbrid
ära. Joint Latent Fine-Tuning kohandab VAE-d ja DiT-i koos.
**Teooria:** partituur on siin sama rollis mis tekst keelemudelil:
diskreetne, muudetav, versioonitav sisend, mille peal mudel
täidab ainult esituse. Eesti nurk: eesti laulu katse puudub ja
eesti keele pikkade vokaalide ning vältevahelduse mõju
sõnaveamäärale on mõõtmata — inglise 5,51 protsenti ei ütle
eesti kohta midagi.

## 2. Hy World 3 — maailm, mille tooli saab Blenderis liigutada

**Fakt:** Tencent Hunyuan teatas Hy World 3-st 22.12.2026,
tehniline raport arXivis 21.12 (2612.34622). Sisend on tekst,
üks või mitu pilti või panoraam; väljund on läbitav 3D-stseen.
Ahel on kolm moodulit: generaator maalib 8K panoraami ja uued
vaated, rekonstrueerija ehitab ühe läbimisega 3D Gaussian
Splatting stseeni (kaameraposed, sügavus, punktipilv ja splatid
koos), koostaja ehk koodiagent eraldab esiplaani objektid
taustast, ehitab need Hy3D-ga tekstuuriga mesh'ideks ja
ekspordib muudetava Blenderi stseeni.

| Väli | Hy World 3 | Hy-World 2.1 (eelkäija) |
|---|---|---|
| Firma / riik | Tencent Hunyuan / Hiina | sama |
| Sisend | tekst, pildid, panoraam | tekst, pilt |
| Väljund | 3DGS stseen + mesh'id + Blender | 3DGS stseen |
| Panoraam | 8K (ainult panoraam, mitte stseen) | madalam |
| Inimhindamine | 3,07 / 5 (200 stseeni, kolmas osapool) | 2,71 |
| Geomeetria | 2,66 / 5, viie mõõtme madalaim | nimetamata |
| Juurdepääs | veebiteenus Tencent kontoga | veebiteenus |
| Kaalud / kood / API hind | avaldamata | avaldamata |

**Fakt (tootja mõõtmised):** kolmanda osapoole inimhindamine
200 stseenil andis üldise 3,07 Hy-World 2.1 2,71, Marble
1.1-Plusi 2,67 ja Lyra 2.0 1,50 vastu; kasutatavuse lävi
graafikul on 3,0 ja geomeetria 2,66 jääb sellest alla, mille
autorid ise nõrgaks kohaks nimetavad. Tencent ehitas viis
brauserimängu genereeritud maailmadesse ja väidab tulistamismängu
kogukulu alla 20 jüaani ehk umbes 3 USD. Ühe kajastuse autor
avas neli stseenifaili: 6,3–7,4 miljonit splatti faili kohta.

Arvutused: üldhinne on eelkäijast 3,07 - 2,71 = **+0,36 punkti**
ehk arvutusena +13,3 protsenti, aga lävest üle ainult 0,07
punkti ja geomeetria 0,34 punkti allpool läve. Splatide vahemik
6,3–7,4M on arvutusena 17,5 protsenti laius — stseeni suurus
ei ole fikseeritud formaat, vaid sisendi funktsioon.

**Tõenäoline:** muudetavus on siin toode, mitte kvaliteet:
taust jääb 3DGS-iks, esiplaani objektid saavad mesh'id,
identifikaatorid ja teisendused, seega tooli liigutamine ei nõua
ruumi uuesti genereerimist. Sama muster mis pakis 225
(koodist video) ja pakis 329 (mentor): genereeritud asi
muudetakse struktuuriks, mida saab edasi töödelda. Eesti keel
käskude keele seas nimetamata; kaalude ja API puudumine tähendab,
et sõltumatut kordust ei ole.

## 3. Pydanticu mudeliregister — 264 mudelit, 57 mõõdetud

**Fakt:** Pydantic AI avaldas 23.12.2026 mudeliregistri
(pydantic.dev/models): 264 mudelit koos iga pakkuja hinnaga
(genai-prices andmetel), näitekoodiga ja skooridega. Register on
ehitatud agentidele sama palju kui inimestele: igal lehel
Markdown koopia, API ja MCP server, curl tagastab Markdowni,
mitte HTML-i. Mudelivalija võtab agendi kirjelduse või koodi ja
tagastab kuni viis järjestatud mudelit põhjendustega; kaks mudelit
järjestavad kandidaate ja skoorid keskmistatakse. Registris on ka
49 otsustusmudelit ehk System 1 mudelit.

| Arv | Väärtus | Meetod |
|---|---|---|
| Registris mudeleid | 264 | Pydantic AI-ga kasutatavad |
| Oma kuus agent-benchmarki jooksnud | 57 | arvutusena 21,6 protsenti registrist |
| Neist ka neli code-mode testi | 53 | arvutusena 93,0 protsenti mõõdetutest |
| Otsustusmudeleid | 49 | arvutusena 18,6 protsenti registrist |
| Vähemalt kolm kolmanda osapoole hinnangut | 115 | arvutusena 43,6 protsenti |
| Tipp 22.12 | Gemini 4 Neon 92,3, 0,78 USD ülesanne | tootja enda benchmark |
| Tipp 29.11 | Claude Fable 5.1 91,0, 1,04 USD ülesanne | sama komplekt, varasem kuupäev |
| Odavaim nimetatud | GPT-6 Luna 58,4, 0,0078 USD ülesanne | arvutusena 133 korda odavam kui Fable |

**Fakt (tootja mõõtmised ja ausus):** kuus testi katavad
tuutorifirma arvelduse, klienditoe, transiidimarsruudi,
investordecki, ettevõtte dokumentidest eraldamise ja teiste
mudelite väljundi hindamise; Combined skoor kaalub kõiki
võrdselt. Code-mode võitis tavalist tööriistakutset 14/18
avatud kaaludega mudelil ja 26/35 kinnisel mudelil 22.12
snapshotis ehk arvutusena 77,8 ja 74,3 protsenti. Kolme nõrgema
mudeli kordus pööras 108/240 paari tulemuse ehk 45 protsenti ja
kolme jooksu keskmiste vahe oli 13 punkti — tootja enda järeldus:
alla 10 punkti vahe ühe jooksu peal on viik. Benchmarki kood
(Pydantic Evals) on avatud, andmestikud ja klienditoe päris
vestlused jäävad kinniseks saastumise ja privaatsuse pärast.

**Teooria:** register on atlase enda idee tootena: mudel, hind
pakkuja kaupa, skoor ja valija ühes kohas, masinloetavalt.
Aga loendus näitab sama auku mis pakkides 11 ja 183: 264 kirjest
on tootja enda mõõdupuuga mõõdetud ainult 57 ja kolmanda osapoole
hinnanguid on vähemalt kolm ainult 115-l. Skoor ilma kuupäeva
ja jooksude arvuta on silt, mitte mõõtmine — register ise
näitab mõlemat, mis on õige suund. Eesti keel benchmarkide
keele seas nimetamata.

## Kokkuvõte ja loendus

**Teooria:** kolme rea ühine joon on muudetav vahevorm.
Mureka-Synth võtab partituuri ja annab esituse, Hy World 3 võtab
lause ja annab Blenderi stseeni, Pydanticu register võtab
agendi kirjelduse ja annab põhjendatud mudelivaliku. Kõigil
kolmel on nõrk koht samas kohas: sõltumatu mõõtmine puudub või
katab ainult osa (MOS 24 kuulajat, inimhindamine 200 stseeni
valimita, benchmark 57/264 mudelil).

Loendus: katmata 3 rida, uut baaskeelemudelit 0/3, kaalud väljas
0/3, sõltumatu skoor 0/3, eesti keel nimetatud 0/3.
Uudised: Grok 4.8 ikka ilmumata (viimane kinnitus 18.–19.12,
nädal 21.12 lubatud), 3,6T treening lubatud täna 24.12
kinnituseta; GLM-5.4 kaalud, Dory2.0 ja Agent-Venus juba
pakkides 331/302/315 kaetud.

## Järjekorda lisatud

1099. Mureka-Synth eesti laulu katse ja kaalude ilmumine:
eesti sõnaveamäär ja vältevaheldus, tämbrinäidise pikkus,
destilleeritud variandi viivitus pärisajas, litsents (pakk 337).
1100. Hy World 3 kaalude/API ilmumine ja sõltumatu hindamine:
geomeetria 2,66 kordus oma valimiga, splatide arv ja failisuurus,
Blenderi ekspordi täielikkus, eesti käsk (pakk 337).
1101. Pydanticu registri loendus kordus 2027-01: kas 57/264
mõõdetute osakaal kasvab, otsustusmudelite 49 rea audit atlase
36. paki vastu, valija kahe järjestaja nimed ja hind (pakk 337).

## Allikad

- Mureka-Synth raport: https://arxiv.org/abs/2612.01613
- Mureka-Synth kokkuvõte: https://www.scholarfeed.org/paper/2612.01613
- Hy World 3 kajastus: https://intelligenz-welt.de/en/articles/tencent-hy-world-3-editable-3d-worlds-text-image/
- Hy World 3 kajastus: https://www.jiazhuangai.com/articles/tencent-hunyuan-hy-world-3-8k-editable-3d-world-2026-en
- Hy World 3 kajastus: https://news.sulat.com/2026/12/23/tencent-hy-world-3/
- Pydanticu register kajastus: https://icreat.ai/ai-news/items/h30mjitlr719vsyrqbvay8hn3
- Pydanticu register kajastus: https://dataphoenix.info/news/pydantic-agent-model-registry-benchmark-disclosure
- Pydanticu dokumentatsioon: https://pydantic.dev/docs/ai/models/overview/
- Uudiste ajatelg: https://whatshot.top/en/ai-timeline?scope=all
