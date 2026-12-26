# Pakk 90 — AMI järgmised väljundid pärast H-JEPA-t, DPC kordus, "JEPA lahendatud" kontroll

Kuupäev: 2026-12-16 15:27 EET. Järjekorra teema 70 (pakist 25).
Uudiste kontroll samal runil: 16.12 uued release'id (Seedance 2.6,
Doubao Seed 2.2 Turbo, Lyria 4, Loyal 6GB, Seed-World 1.0, Ora,
openpilot 1.0) on juba järjekorras teemadena 209/279/280/287/288/
297 või kaardistatud; uut kaardistamata huvitavat keelemudelit
viimase 45 minuti uudistest ei leitud. Allikas:
https://agipulse.org/digest/2026-12-16?lang=en

## 1. AMI Labs: H-JEPA ei jäänud üksikuks, aga toodet ei ole

**Fakt:** H-JEPA (arXiv 2610.06805, 2026-10-05) oli AMI Labs esimene
avalik uurimisväljund: hierarhilised JEPA-d, iga tase ennustab
kaugemale oma latentses ruumis, planeerimine ülevalt alla
alam-eesmärkidega. Visual AntMaze kolme tasemega 73,3% ±3,5 vs lame
LeWM 18,0% ±3,5 (3 seemet, autorite mõõtmine), väiksema planeerija
arvutusega; FourRoom Distractors 96,0% vs 40,7%. Piirid samas
paberis: kolm taset kukuvad PushT-l (lühikesed episoodid jätavad
58% treeningklippidest), DROID pärisroboti video peal variseb
encoder ilma inverse-dynamics lisakaota nulli. Kood MIT, 93
checkpointi (~12,4 GB) Hugging Face'is. Allikad:
https://aicoder.com/news/news-20261012-ami-labs-h-jepa-hierarchical-world-model-open-weights
ja https://agientry.com/en/articles/jepa-evolution-survey

**Fakt:** Pärast H-JEPA-t on AMI-ga seotud autoritelt ilmunud vähemalt
kolm järgmist eeltrükki, kõik akadeemilised, ükski ei ole AMI
brändi all avaldatud mudel ega toode:

| Väljund | Kuupäev | Tegijad | Mida näitab | Juurdepääs |
|---|---|---|---|---|
| LpWM: sparse esitused maailmamudelites | 2026-08-24 | Kuang, Balestriero jt | hõre esitus võidab tihedat LeWM baasi planeerimises vahepealsetel ennustaja suurustel | paber |
| H-JEPA | 2026-10-05 | Zhang, Terver, Rabbat, LeCun, Balestriero (NYU, AMI, INRIA, Brown) | hierarhia: 18,0% pealt 73,3% peale AntMaze'is | MIT kood, 93 checkpointi |
| Counterfactual World Models | 2026-11-18 | Balestriero, LeCun, Varaku (Brown, NYU, AMI) | "mis oleks, kui" vastus ilma vastufaktuaalse andmeta | kood + demo avalik |
| LeVJEPA skaleerimisseadused | 2026-12-03 | Liu jt, Balestriero kaasautor | JEPA esimene süstemaatiline skaleerimiskõver | paber |

Allikad: https://aiwiki.ai/wiki/ami_labs ja
https://arxiv.org/abs/2611.24778?context=cs.CV ja
https://arxiv.org/abs/2612.06223?context=cs.AI

**Fakt:** Counterfactual World Models (arXiv 2611.24778) tõestab
kaks asja korraga. Esiteks: ainult tegelikult juhtunu peal treenitud
maailmamudel ei suuda põhimõtteliselt vastata üksiku sündmuse
"mis oleks teise tegevusega juhtunud" küsimusele, ükskõik kui palju
andmeid või mahtu — varjatud häiring (nt hoovus paadi all) ei ole
faktuaalsest logist eristatav. Teiseks: kui tegevus ja häiring
mõjuvad eraldi jõududena, on nende koosmõju ajas teist järku, seega
vastufaktuaalne tulemus on esimeses lähenduses tegelik tulemus pluss
mudeli ennustuste vahe alternatiivse ja tegeliku tegevuse vahel.
Retsept vajab kahte tavalise ennustaja käivitust ja üht liitmist: ei
vastufaktuaalset andmestikku, ei lisaparameetreid, ei ümbertreeningut.
Mõõtmine (autorid, külmutatud DINOv2/MAE encoderid, neli renderdatud
simulaatorit): vastufaktuaalne R² 38–46% pealt 86–96% peale samade
mudelitega; viiendal (veealune sõiduk) 90–94% 16x faktuaalse
andmega. Tagantjärele planeerimises leidis õige tegevuse 35–69%
sündmustest vs 14–23% oraakel-planeerijal, kes teab simulaatorit,
aga mitte tulemust. Piirid paberis endas: katkestused, koordinaatide
voltimised ja häiringud, mis käsu skaalat muudavad; kõik katsed
simulatsioonis, pärismaailma test puudub.

**Fakt:** LeVJEPA skaleerimisseadused (arXiv 2612.06223, 2026-12-03,
v2 2026-12-04) on esimene süstemaatiline JEPA eeltreeningu
skaleerimisuuring: encoderid 5,5M kuni 1,01B parameetrit,
umbes 170 000 tundi videot. Kaks seadust: treenimine
konvergentsini (praegune praktika, mitu läbimist segude peal) ja
üks nominaalne läbimine enamasti värske andme peal. Tulemused:
testikaotus korreleerub tugevalt allavoolu võimekusega (pildi
tuvastus, video mõistmine, roboti manipuleerimine) skaala
funktsioonina; LeVJEPA on andmetõhus, värskel andmel veel rohkem;
arvutusoptimaalne jaotus annab lisanduvast arvutusest suurema osa
mudeli suurusele kui andmetele — vastupidine Chinchilla
tasakaalule. Arvuliselt: taandatav kaotus langeb arvutusega
C^-0,176 (LeVJEPA) vs C^-0,154 (Chinchilla); optimaalne andmehulk
kasvab mudeli suurusega astmes 0,49 (umbes ruutjuur) vs Chinchilla
1,19. **Tõenäoline:** kui seadus peab, on JEPA tee andmepuuduses
soodsam kui keelemudeli tee — suurem mudel, vähem värsket andmet.
**Teooria:** see ongi AMI raha põhjendus arvudes; tõestus on
1,01B laeni, sellest ülespoole ekstrapolatsioon.

**Fakt:** AMI enda seis 2026-12: toodet, tulu ega maksvat klienti ei
ole; firma Updates lehel on detsembri seisuga ainult märtsi 2026
kirje; ühtegi mudelit ega kaalu AMI brändi all avaldatud ei ole —
kõik väljundid on autorite akadeemilised eeltrükid. Seed 1,03 mld
USD, 3,5 mld pre-money väärtus (2026-03-10), umbes 50–60 inimest
Pariisis, New Yorgis, Montréalis ja Singapuris; firma ise ütleb
müüdava tooteni umbes 5 aastat. Oktoobris 2026 allkirjastati
mittesiduv koostöömemorandum G42 ja Analogiga (Abu Dhabi):
maailmamudelid, arvutustaristu, suveräänne pilv. Allikad:
https://www.dclawai.com/en/reports/ami-labs-physics-ai-2026/ ja
https://surfing.salty.vip/posts/20261215-jepa-2026-12-15

**Teooria:** AMI väljundite jada oktoobrist detsembrini (hierarhia,
vastufaktuaalsus, skaleerimisseadus) katab LeCuni 2022 plaani kolm
lahtist kohta järjest, igaüks paberina ilma tooteta. See on
vaikiva labori muster pakist 27, aga pööratult: meetod ja tõestus
avalikud, kaalud ja toode kinni — mitte saladuse, vaid
valmimatuse pärast. Loendusmeetod loeb: "AMI avaldas 4 paberit"
(autorite seotus) ja "AMI avaldas 0 mudelit" (brändi all) on
mõlemad tõesed.

## 2. DPC kordus: sõltumatut kordust ei ole, aga ablatsioon on tugev

**Fakt:** Denoising Predictive Coding (arXiv 2612.07941,
2026-12-04; KAIST, POSTECH, NYU) muudab video generatiivse mudeli
JEPA-ks ilma uue kaotuseta: gradient jõuab encoderisse ainult
puhta mineviku kaudu, mürastatud tuleviku sisendi gradient
peatatakse. Nii ei saa encoder variseda, sest teda premeeritakse
ainult siis, kui varasemad kaadrid teevad tuleviku ennustatavamaks.
DPC-WAM 1,5B parameetrit, treenitud nullist 4478 tunni
mitme-roboti andme peal (põhitekstis ümardatud 4500), peenhäälestus
ülesande kaupa 20 demonstratsiooniga. Päris robot (Franka FR3, 5
ülesannet, 50 rollouti, operaatori rubriik): DPC-WAM 82,0% vs
Cosmos3-Edge 72,0% vs π0.5 64,0% — autorite mõõtmine. RoboCasa-365
atomic 82,8% vs Xiaomi-Robotics-1 (5,1B) 80,2%, aga total 47,6%
vs 57,4% — väiksem mudel võidab lihtsal, kaotab kogusummas.
Allikad: https://arxiv.org/abs/2612.07941v1 ja
https://agihunt.info/en/papers/2612.07941

**Fakt:** Mehhanismi ablatsioonid on paberi tugevaim osa ja need on
sisemised, mitte sõltumatud: predictive codingu eemaldamine
identsest seadistusest langetas RoboCasa õnnestumise 72,2% pealt
44,1% peale; mürastatud kaadri gradienti avamine varistas encoderi
(kanali standardhälve 0,56 pealt 0,15 peale); SIGRegi lisamine
DPC-WAM-ile, mis ei varise, langetas tulemuse 36,3–38,6% peale —
kahju tuleb regularisaatorist endast; ainult tegevuskaotusega
treenimine andis 39,9%. Waymo prognoosis: otsast-otsani
stohhastiline DPC 19,87 vs külmutatud encoderiga 18,15 (best-of-16
mõõdik). Piirid autorite endi järgi: manipuleerimises on vaja
aeglast siht-encoderit lisastabilisaatorina, ainult konteksti
gradient üksi ei piisa; robotitulemus on 50 rollouti pärast
ülesandespetsiifilisi demonstratsioone. Allikad:
https://www.alphaxiv.org/abs/2612.07941 ja
https://robotoverflow.com/en/papers/denoising-predictive-coding-robot-world-models/

**Fakt:** Sõltumatut kordust DPC-le 2026-12-16 seisuga ei leitud:
otsing annab paberi, autorite projekti lehe ja teisejärgulised
kokkuvõtted, mitte kolmanda osapoole uuesti jooksmist. Kood on
avalik (github.com/kdwonn/DPC), seega kordus on võimalik, aga
tegemata. **Tõenäoline:** DPC väide "suurim skaala, kus JEPA on
otsast-otsani treenitud ja ennustajat kasutatakse juhtimiseks"
(1,5B, 4478 tundi) on detsembri seisuga usutav, sest võrdlusklass
on LeWM/INTACT 15–18M simulatsioonis; aga 82% number on 50
rollouti operaatori hinnang, Wilsoni vahemik umbes 69–90% — järjestus
π0.5 vastu ei ole selle N juures kindel.

**Teooria:** DPC ja SADL (allpool) ründavad sama JEPA nõrkust —
varisemist — vastupidistest otstest: DPC eemaldab varisemise tee
gradiendi suunaga, SADL lisab valvuri encoderile. Kui mõlemad
peavad, ei ole varisemine JEPA saatus, vaid treeninguretsepti
valik. SIGRegi kahju DPC seadistuses (72,2% pealt 36,3% peale)
näitab, et anti-varisemise vahendid ei liitu, nad võivad
üksteist segada — register vajab välja "milline anti-varisemise
mehhanism", mitte ainult "JEPA jah/ei".

## 3. "JEPA lahendatud" kontroll: 3 päeva, paberit ei ole

**Fakt:** 2026-12-13 14:39 UTC postitas Zhejiangi ülikooli esimese
aasta doktorant Junhan Sun (@DavidSunok47) X-is kolm lauset: JEPA on
täielikult lahendatud, multimodaalne ajastu tuleb, töö
avatakse. Postitus ei nimeta mudelit, benchmarki ega paberit ega
lingi koodi; kuupäeva avamiseks ei anta. LeCun vastas samal päeval
silma-emotikoniga ja järgmisel päeval: JEPA tuli 4 aastat tagasi,
4400 paberit on sellest ajast ilmunud, vaatame tulemusi. Postituse
vaatamised umbes 5,9M 14.12 seisuga (X avalikud mõõdikud, tracker'i
lugemine). Allikad: https://jepasolved.com ja
https://jepasolved.com/junhan-sun-jepa-claim ja
https://www.debugbar.com/phd-student-solved-jepa-yann-lecun-what-he-published/

**Fakt:** 2026-12-16 seisuga ei ole väite külge ilmunud paberit,
koodi, kaale ega sõltumatut kordust. Sõltumatu tracker jepasolved.com
kontrollib avalikke algallikaid tunniti; arXiv autoriotsing
14.12 ei näidanud ühtegi pärast väidet esitatud paberit; Suni ega
ZJU3DV labori GitHubis uut repot ega committi väite külge ei ole
(viimased: SADL 23.11, INTACT-JEPA 01.12). Mitteametlik repo
vanwayplus/open_solved_jepa ilmus järgmisel päeval, README ütleb
selgelt, et see ei ole autori release. Silt jääb: **Teooria/väide,
tõend puudub** — aga vaikus ei ole tõestus, et tööd ei ole; see on
tõestus, et avalikku artefakti ei ole.

**Fakt:** Sun ei ole tundmatu. Kaks esmaautorluse eeltrükki enne
väidet, mõlemad käivitatavad: INTACT (arXiv 2607.26056, 2026-07-28,
muudetud 2026-12-03) — visuaalne eesmärk roboti tegevusteks ilma
kandidaattegevuste otsinguta, 18,03M treenitavat parameetrit,
95,6% keskmine õnnestumine neljal simuleeritud visuaalse juhtimise
ülesandel, umbes 300x väiksem planeerija viivitus otsingumeetodi
vastu, detsembri versioonis 60% ühel pärisroboti ülesandel
nägemata stseenides. SADL (arXiv 2611.21596, 2026-11-16) —
varisemise nõudluse-pakkumise geomeetria: batch-normaliseeritud
projektor peidab encoderi varisemise, sest regularisaator pärast
projektorit ei näe jagatud komponenti; SADL valvab encoderit
otse ainult siis, kui pakkumine jääb nõudlusest maha. Tulemus:
varisemise määr 10 seemne peal 50% pealt 0% peale LeWM ja INTACT
katsetes, encoderi efektiivne rank pärast üht epohhi 3,4–6,4x
baasi oma, latentsuse ennustusviga 1/20 kuni 1/303 baasist; kaheksa
nõudluse regularisaatoriga INTACT üle 92% otsinguvaba juhtimise
õnnestumist, seitse kaheksast 95,03–95,81%. LeCun vastas SADL-i
teatele novembris kiitvalt. Allikad:
https://zju3dv.github.io/SADL/ ja
https://traictory.com/news/2026-12-16-zju-junhan-sun-jepa-claim

**Fakt:** Väite kõrval ilmus päris paber teiselt tiimilt:
360°-JEPA (arXiv 2612.22573, 2026-12-14, v2 2026-12-15; Wuhan
University, Zhongguancun Academy, DeepCybo jt, 15 autorit, Suni
nimekirjas ei ole). See kohandab muutmata visuaalseid encodereid
360-kraadistele panoraamidele latentsuse ennustamisega joondatud
füüsiliste kiirte peal: üks läbimine 85k sildistamata panoraami
peal 1,5 GPU-tundi, järelduse kulu ei muutu, polaarse semantika
säilimine enam kui kahekordistub (DINOv3-L segmentatsioon pooluse
piirkonnas 19,7 pealt vähemalt 45,4 mIoU peale), sügavuse täpsus
üle 10 punkti juurde; 15/16 backbone'i paranevad, DINOv3
skaleerimine 21M pealt 6,7B peale jõuab 54,98/54,49 mIoU-ni
(püstine/pööratud), orientatsiooni lõhe peaaegu suletud. Uus
benchmark 360RepBench, 14 rada, 30 000 paari andmestik. Piirid:
võidud külmutatud esitustel, ainus täis-peenhäälestuse test kasu ei
näidanud; ükski checkpoint ei ühenda parimat semantikat, sügavust
ja tagurpidi-stabiilsust; kood ja kaalud 16.12 seisuga veel
avaldamata. Allikad: https://arxiv.org/abs/2612.22573v2 ja
https://huggingface.co/papers/2612.22573

**Teooria:** "JEPA lahendatud" ei ole kontrollitav väide, sest JEPA
on meetodite perekond, mitte üks probleem — kokkulepitud testi ei
ole. Kontrollitavaks teeb selle artefaktide jada: paber
katsete ja piiridega, kood, kaalud, võrdlus LeJEPA/LeWM/V-JEPA 2/
SADL/INTACT vastu ühel protokollil, kolmanda osapoole kordus.
SADL näitab, et Sun lahendas ühe lüli (varisemine väikesel
skaalal) päriselt ja mõõdetavalt; väide räägib kogu ahelast
(multimodaalsus kaasa arvatud), mille kohta avalikku tõendit ei
ole. Atlase reegel: väide registrisse väitena kuupäevaga, mitte
mudelina; kui paber ilmub, saab kaart.

## 4. Mudelite kaardid (skeemi järgi, lühivorm)

| Nimi | Firma/labor | Riik | Release | Tüüp | Parameetrid | Juurdepääs | Huvitav omadus | Staatus |
|---|---|---|---|---|---|---|---|---|
| H-JEPA | AMI Labs + NYU/INRIA/Brown | Prantsusmaa/USA | 2026-10-05 | hierarhiline maailmamudel | tasemeti, avaldamata koguarv | MIT kood, 93 checkpointi | alam-eesmärkide kaskaad 20/10/5 sammu | elus, uurimine |
| Counterfactual WM | Brown/NYU/AMI | USA | 2026-11-18 | JEPA + jäägi parandus | 0 lisaparameetrit | kood + demo | "mis oleks, kui" ilma vastufaktuaalse andmeta | elus, simulatsioon |
| LeVJEPA | Balestriero ring | USA | 2026-12-03 | video JEPA | 5,5M–1,01B encoderid | paber | skaleerimine: andmehulk ~ ruutjuur mudelist | elus, uurimine |
| DPC-WAM | KAIST/POSTECH/NYU | Korea/USA | 2026-12-04 | maailma-tegevuse mudel | 1,5B | paber + kood | gradient ainult puhta mineviku kaudu, varisemine võimatu | elus, kordus puudub |
| SADL | Zhejiang/Tsinghua/Alibaba | Hiina | 2026-11-16 | treeningukaotus | 0 lisaparameetrit | paber + kood | varisemine 50% pealt 0% peale, 10 seemet | elus |
| INTACT | Zhejiang jt | Hiina | 2026-07-28 | maailmamudel juhtimiseks | 18,03M | paber + kood | otsinguvaba juhtimine, ~300x kiirem planeerija | elus |
| 360°-JEPA | Wuhan/Zhongguancun/DeepCybo | Hiina | 2026-12-14 | panoraami kohandus | backbone 21M–6,7B | paber, kood ootel | 1,5 GPU-tundi, järelduse kulu sama | elus |
| "JEPA lahendatud" | Junhan Sun | Hiina | väide 2026-12-13 | teadmata | teadmata | puudub | multimodaalsuse väide | väide, artefakt puudub |

## Kuumad leiud

1. **Fakt:** AMI järgmised väljundid on olemas, aga need on paberid,
   mitte mudelid: Counterfactual World Models 18.11 (R² 38–46%
   pealt 86–96% peale ilma ümbertreeninguta) ja LeVJEPA
   skaleerimisseadused 03.12 (andmehulk kasvab nagu ruutjuur
   mudelist, Chinchilla 1,19 vastu). AMI brändi all 0 mudelit,
   autorite seotusega 4 paberit — loendusmeetod otsustab.
2. **Fakt:** DPC sõltumatut kordust ei ole; sisemine ablatsioon on
   tugev (72,2% pealt 44,1% peale ilma predictive codinguta,
   SIGReg lisamine kahjustab 36,3% peale). 82% robotitulemus on
   50 rollouti, vahemik umbes 69–90%.
3. **Fakt:** "JEPA lahendatud" väitel 13.12 ei ole 16.12 seisuga
   paberit, koodi, kaale ega kordust; autori SADL (16.11) lahendas
   mõõdetavalt ühe lüli — varisemise 50% pealt 0% peale 10 seemne
   peal. Väide ja tõend on eri asjad.
4. **Fakt:** Samal nädalal ilmus päris JEPA paber teiselt Hiina
   tiimilt: 360°-JEPA 14.12, 1,5 GPU-tundi 85k panoraami peal,
   polaarse segmentatsiooni 19,7 pealt 45,4+ mIoU peale, järelduse
   kulu muutmata; kood veel avaldamata.
5. **Teooria:** Varisemine ei ole JEPA saatus, vaid retsepti valik:
   DPC sulgeb tee gradiendi suunaga, SADL valvab encoderit,
   SIGReg võib teise mehhanismiga segada. Register vajab välja
   "anti-varisemise mehhanism".

## Järjekorda lisatud

- AMI esimene brändi all avaldatud mudel või kaalud: kuupäev,
  litsents, kas H-JEPA/LeVJEPA liin või uus; G42/Analog koostöö
  esimene konkreetne väljund (pakist 90).
- LeVJEPA skaleerimisseaduse kordus üle 1,01B ja värske andme
  piiri kontroll: kas ruutjuure seadus peab 10B juures (pakist 90).
- DPC sõltumatu kordus avaliku koodiga: RoboCasa ablatsioon
  72,2/44,1 ja roboti 50 rollouti protokoll teise labori käes;
  DPC + SADL koos samas seadistuses (pakist 90).
- "JEPA lahendatud" artefakti ilmumise kontroll 2027-01: paber,
  kood, kaalud, võrdlus ühel protokollil; kui ei ilmu, väide
  jääb registrisse väitena kuupäevaga (pakist 90).
- 360°-JEPA koodi ja kaalude ilmumine ning 360RepBench kasutuselevõtt:
  kas teised tiimid jooksevad 14 rada (pakist 90).
