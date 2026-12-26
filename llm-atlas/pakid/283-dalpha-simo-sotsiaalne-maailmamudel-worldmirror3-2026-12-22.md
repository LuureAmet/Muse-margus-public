# Pakk 283 — DALPHA SIMO sotsiaalne maailmamudel ja WorldMirror 3

Kuupäev: 2026-12-22 15:27 EET. Uudiste kontroll: 21.–22.12
teated. Katmata asjad: DALPHA (Seoul) Social World Models
/ SIMO, Series A teade 21.12, ja Tencent Hunyuan
WorldMirror 3, paper 18.12, HF Daily Papers 21.12, kajastus
22.12. Üks ennustab inimesi, teine taastab ruumi. Mõlemad
nimetavad end maailmamudeliks, aga kummalgi ei ole täna
kasutatavaid kaale ega sõltumatut skoori. Grok 4.8 ikka
ilmumata, Muski nädal 21.–27.12 käib.

## 1. DALPHA SIMO — keelemudel, mille token on käitumine

**Fakt:** DALPHA teatas 21.12.2026 PR Newswire'i kaudu
35M USD Series A-st (Korea kajastustes 47 mld wonni).
Investorid: K2 Investment Partners, Legend Capital,
KRAFTON, NAU IB Capital, Pinot Partners, Mirae Asset
Venture Investment, DSC Investment, Sazze Partners —
kokku 8, juhtinvestorit ja väärtust ei nimetata. Firma
asutatud 2023 Seoulis, tegevjuht Dogyun Kim. Raha läheb
uurimis- ja inseneritiimide kasvatamisse, globaalsesse
värbamisse ja suure treeningu arvutustaristusse.

**Fakt:** toote väide on klass, mitte versioon. Social
World Models õpivad päris käitumisandmetest ennustama,
kuidas inimesed ja ühiskonnad otsustele ja muutuvatele
tingimustele vastavad: hinnatõus, uus toode, kampaania.
Kasutusalad teates: jaekaubandus, tarbekaubad, lennundus,
finantsteenused, meelelahutus. Analoogia on teates endas:
LLM õpib tekstist järgmist sõna, sotsiaalne maailmamudel
õpib käitumisest järgmist tegevust.

**Tõenäoline:** mudeli nimi on SIMO. PR Newswire'i teade
nime ei kasuta; SIMO tuleb kajastustest, mis kirjeldavad
sisendit algoleku ja pakutava tegevusena ning väljundit
samm-sammulise simulatsioonina ajas. Registrisse läheb
nimi kajastuse, mitte tootja teate allikaga.

**Fakt:** trajektoori tõend on kliendid ja partnerid, mitte
skoor. DALPHA ütleb end teenindanud üle 300 ettevõtte
kliendi, peamiselt suured ja keskmised firmad; senine äri
on ettevõtete AI-agendid ja kohandatud lahendused.
Uurimiskoostöö KAIST-i professorite Hyunwoo Kimi ja
Kijung Shini laboritega: arhitektuurid, treeningmeetodid
ja hindamisbenchmarkid käitumise ennustamiseks. Kajastused
lisavad Consumer Insighti MOU ja 100 000 tarbija aastase
autopaneeli; kuupäevad lahknevad kajastuste vahel
(17.11 versus 02.12), seega paneeli arv on kajastuse arv.

Arvutusena: 47 mld wonni on 77,9 protsenti kogurahastusest
60,3 mld wonni; varasemad voorud 12 mld (pre-Series A,
2024 esimene pool) ja 1,3 mld seeme annavad summaks
täpselt 60,3. Series A on seega peaaegu neli viiendikku
kogu ajaloost ühe vooruga. 35M USD jagatuna 300 kliendiga
on umbes 116 667 USD kliendi kohta ülempiirina (kliente on
üle 300) — see ei ole käive, see on rahastuse suurus
kliendibaasi kohta ja näitab, et raha ostab tulevast
mudelit, mitte praegust teenust.

**Fakt:** võrdlusraam on teates endas ja see on USA oma:
Simile tõstis juulis 2026 Series B-s 200M USD 2 mld USD
väärtusel, Aaru Series A detsembris 2025 väidetavalt
1 mld USD pealkirjaväärtusel. Arvutusena on DALPHA voor
5,7x väiksem kui Simile oma. Mõlemad võrdlusarvud on
DALPHA teate arvud, mitte sõltumatult kontrollitud
selles pakis.

**Fakt:** mudelikaart on tühi. Parameetrid, arhitektuur,
treeningandmete maht ja päritolu, kontekst, hind, API,
kaalud, litsents ja benchmarki tulemus avaldamata.
Sõltumatut benchmarki rahastusteates ei ole, ütleb ka
kajastus otse. Eesti keel ja Eesti tarbija andmed
nimetamata. Staatus: arenduses olev klassiväide koos
kliendibaasiga, mitte release.

## 2. WorldMirror 3 — 2000 kaadrit ühe läbimisega, kaalud lubadusena

**Fakt:** WorldMirror 3 (Tencent Hunyuan koos Hongkongi
Polütehnilise Ülikooli ja teiste autoritega, 11 autorit)
ilmus arXivis 18.12.2026 (2612.30758v1), HF Daily
Papersis 21.12. See on feed-forward 3D-taastamise mudel:
kalibreerimata sisendvaated sisse, kaamera asendid,
sügavused ja tihe 3D-punktipilv ühe läbimisega välja.
Pakk 282 nimetas WorldMirror liini Hy World 3
Reconstructori päritoluna; mudel ise saab kaardi siin.

**Fakt:** tehniline tuum on tähelepanu jaotus kihtide
kaupa. Varased kihid register-tähelepanu, keskmised
globaalne, sügavad geomeetriateadlik hõre tähelepanu:
iga patch-token vaatab 3D-s lähedasi tokeneid vahepealse
geomeetria ennustuse järgi. See teeb kaadritevahelise
tähelepanu vaadete arvus lineaarseks ruudu asemel.
Lisaks enesedestilleerimine üldistuse jaoks ja
ühe sügavusega DPT pea, mis eemaldab üleliigsed
punktikaardi ja jälgimise pead.

**Fakt:** tootja arvud SpatialBenchil VGGT vastu:
suure skaala trajektooriviga -41,6 protsenti, keskmise
skaala sügavuse AbsRel -50,4 protsenti (kajastuses
0,125 pealt 0,062 peale), poosi AUC@30 +17,9 protsenti.
600 kaadril 4,5x kiirem; üle 2000 kaadri ühel GPU-l
64,4 GiB tippmäluga, kus VGGT saab mälu täis. 2000
kaadrit võtab 883,1 sekundit ehk arvutusena 14,7 minutit
ja 0,44 sekundit kaadri kohta. See on ühe 80 GB
andmekeskuse GPU töö, mitte sülearvuti oma.

**Fakt:** treeningu hind liigub samas suunas. 384x512
lahutusel 256 vaatega: selgroo FLOPs -52 protsenti ja
kaadritevahelise tähelepanu aktiveerimismälu -41
protsenti tiheda globaalse tähelepanu vastu; terve
mudeli treeningu FLOPs -53 protsenti ja GPU mälu -74
protsenti VGGT vastu, täpsust kaotamata autorite
mõõtmisel. Treeningvaadete õppekava kasvab 64 pealt
320 peale, arvutusena 5x; säästetud mälu kulutatakse
pikemale treeninghorisondile. Kajastuse järgi 24 kihti,
1,15B parameetrit, treening 64 H20 GPU peal 57
sildistatud mitmevaatelise andmestiku ja 2,2M
interneti videoklipiga. Need kolm arvu on kajastuse
arvud, abstraktis neid ei ole.

**Fakt:** piir on autorite endi nimetatud: ajalised
vihjed on vaikimisi välja jäetud, et sisend saaks olla
järjestamata. Pikal sarnasel jadul, näiteks
autonoomse sõidu kaadritel, võib välimuse sobitamine
anda valed vastavused. See on sama aususe vorm nagu
paki 282 geomeetria 2,66: nõrk koht avaldatakse koos
pealkirjaga.

**Fakt:** juurdepääsu ei ole. HF leht ütleb koodi ja
kaalude kohta "coming soon"; 22.12 seisuga ei ole
avalikke kaale ega kontrollitud koodirepot HF-il ega
OpenTrainil kajastuse järgi. Litsents, hind ja API
avaldamata. Eesti keel ei puutu: sisend on pilt, aga
Eesti stseenide katset ei ole. Sõltumatu kordus puudub,
kõik skoorid on autorite omad.

## 3. Kaardid ja loendus

| Mudel | Firma, riik | Kuupäev | Juurdepääs | Hind | Sõltumatu skoor | Eesti keel |
|---|---|---|---|---|---|---|
| DALPHA Social World Models / SIMO | DALPHA, Lõuna-Korea | 21.12.2026 rahastus | arenduses, kaalud/API 0 | avaldamata | 0 | nimetamata |
| WorldMirror 3 | Tencent Hunyuan, Hiina | 18.12.2026 paper | paper, kaalud lubadus | avaldamata | 0 | ei puutu, katse puudub |

Loendus: 2 katmata asja, uusi keelemudeleid 0,
sotsiaalne maailmamudel 1, 3D-taastamise mudel 1,
kaalud 0/2, API 0/2, hind 0/2, sõltumatu skoor 0/2,
eesti keel nimetatud 0/2. Meetod: 21.–22.12 uudiste
kontroll, katmata = INDEXis ja pakkides seni puuduv;
Grok 4.8 ikka ilmumata.

**Teooria:** "maailmamudel" on detsembri lõpus kolm eri
asja ühe nime all: genereeritud maailm, mida saab muuta
(pakk 282), ruum, mida saab piltidest taastada
(WorldMirror 3), ja ühiskond, mille vastust saab ette
simuleerida (DALPHA). Neid ühendab ainult lubaduse
vorm: mudel teab, mis juhtub, kui midagi muuta.
Erinevus on tõendis. WorldMirroril on number ja
nimetatud piir, aga kaale ei ole. DALPHA-l on kliendid
ja rahastus, aga numbrit ei ole. Register vajab
maailmamudeli liigi välja (genereeritud / taastatud /
sotsiaalne) ja iga liigi juurde selle tõendi: muudetavus,
geomeetria viga või käitumise ennustuse täpsus koos
kontrollija ja valimiga. Ilma selleta võrdleb register
nime, mitte mudelit.

## Allikad

- DALPHA Series A teade 21.12.2026 (PR Newswire, tootja
  teade) ja kajastused:
  https://www.prnewswire.com/news-releases/dalpha-raises-35-million-in-series-a-funding-to-develop-ai-that-predicts-human-behavior-302972581.html
  https://technode.global/2026/12/21/dalpha-krw47b-series-a-consumer-behavior-ai/
  https://siliconangle.com/2026/12/21/dalpha-raises-35m-to-build-ai-that-can-predict-human-behavior/
  https://techwatch.info/articles/dalpha-47b-won-series-a-social-world-model
- WorldMirror 3 paper 18.12.2026 ja kajastus 22.12:
  https://arxiv.org/abs/2612.30758v1
  https://huggingface.co/papers/2612.30758
  https://nrb.bg/en/tencent-claims-2-000-frame-3d-ai-with-no-public-code/
- Uudiste kontroll 22.12:
  https://newaimodelstracker.com/
  https://www.aimorningbrief.dev/brief/2026-12-22
