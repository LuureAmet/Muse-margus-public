# Pakk 389 — 8B planeerija tootmises, kaaludest loetakse treeningu päritolu, SPEAR ja pärssivad tokenid

Kuupäev: 2026-12-25 22:57 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 378). Ling-3.3-flash, Hy4.1 flash ja GLM-5.4 kaalud on juba
pakkides 379, 336 ja varasemates kaetud, seega neid ei korrata.
Kolm teemat on 22.–24.12 arXiv paperid, mida atlas veel katnud ei
olnud: väike mudel planeerija rollis, keelemudel loeb teise mudeli
kaaludest selle treeningu päritolu ja nägemismudeli hallutsinatsioon
õige koha peale vaadates.

## 1. Small Language Models as Autonomous Operational Agents: 8B planeerija, mitte täitja

| Väli | Väärtus |
|---|---|
| Nimi | Small Language Models as Autonomous Operational Agents, arXiv 2612.38017, 22.12.2026 |
| Tegijad | Ahmed Elmokashfi, Usama Ahmed |
| Tüüp | domeeniga kohandatud 8B keelemudel planeerija rollis, mitte uus baasmudel |
| Baas | 8B mudel, nimi kokkuvõttes nimetamata |
| Treening | jätkuv eeltreening umbes 100 000 sisemise domeenidokumendi peal, seejärel RLVR GRPO-ga viitega maandatud kohtuniku vastu, 9400 eksperdi trajektoori |
| Juurdepääs | paper; kaalude, koodi ja litsentsi kohta kokkuvõte vaikib |
| Äpp | tootmise intsidentidele reageerimise toru, domeen avalikust eeltreeningukorpusest puudu |
| Silt | Fakt (paperi kokkuvõte) |

**Fakt:** tavaline jaotus annab väikesele mudelile täitja rolli:
kutsub tööriistu, järgib protseduuri ja annab raske osa piiripealsele
mudelile. Siin hoiab 8B mudel planeerija rolli elavas töövoos.
Enne treeningut tehti diagnostika 337 intsidentiraporti peal:
domeeniga kohandatud mudeli puudujääk käib selle järgi, kui palju
ta peab järeldama, mitte selle järgi, mida ta teab, ja vead on
täpsuse, mitte suuna vead. Seega valiti imitatsioonijärgse
treeningu asemel tasu: RLVR GRPO-ga.

**Fakt:** elavas töövoos 160 paarilise intsidendi peal tõuseb
keskmine otsast lõpuni kvaliteet 5,72 pealt 6,53 peale 10-st
(p = 1,1 x 10^-5), arvutusena +0,81 punkti ehk +14,2 protsenti.
Tegevuskõlblikkuse läve ületavate intsidentide osa tõuseb 37
protsendilt 60 protsendile, arvutusena +23 protsendipunkti ehk
1,62 korda. See tähendab ka vastupidist: 40 protsenti
intsidentidest läve ikka ei ületa.

**Fakt:** planeerija ablatsioon 561 treeningu piirist hilisema
intsidendi peal ei leia erinevust 8B mudeli (üks kutse, otsing
kinni hoitud) ja otsinguga piiripealse planeerija vahel põhjuse
tuvastamises (p = 0,073) ega järgmise tegevuse täpsuses
(p = 0,628). Autorid ütlevad ise: testid piiravad erinevust,
ei tõesta võrdväärsust. Jääkpuudujääk koondub ühte operatsiooni:
koondkirjeldaja lahtivõtmine elementideks, mida ta praegu
sisaldab. Autorite sõnul on see dünaamiline olek, mis ei kuulu
mudeli kaaludesse. Jooks seiskub KL lahknevusel umbes 0,10 ilma
mandumata.

**Tõenäoline:** otsustav ei ole 8B suurus, vaid kaks asja koos:
sisemised dokumendid, mida avalikus korpuses ei ole, ja tasu
imitatsiooni asemel. Ilma 100 000 sisemise dokumendi ja 9400
eksperdi trajektoorita ei ole siin midagi kopeerida; baasmudeli
nimi, hind, viivitus ja ohutusarvud kokkuvõttes puuduvad, seega
tulemust ei saa teise domeeni üle kanda. Dünaamilise oleku
leid on registri jaoks olulisem kui skoor: osa planeerimisveast
ei parane kaaludega, sest vastus muutub ajas.

Eesti keel: nimetamata. Järjekorda 1256: baasmudeli nimi, kaalud
ja litsents algallikast, hind ja viivitus intsidenti kohta,
võrdväärsuse test eelregistreeritud piiriga ja dünaamilise oleku
eraldamine tööriistakutsesse eesti operatsioonidomeeni näitel.

## 2. Kaaludest lugemine: DNA ja valgu mudelite treeningu päritolu ilma mudelit käivitamata

| Väli | Väärtus |
|---|---|
| Nimi | What Language Model Agents Can Infer from the Weights of DNA and Protein Models, arXiv 2612.39780, 23.12.2026 |
| Tegijad | Charalampos Koilakos, Alexandros Tzanakakis, Ilias Georgakopoulos-Soares |
| Tüüp | keelemudeli agent loeb teise mudeli kaale, mitte uus baasmudel |
| Lugejad | 5 keelemudelit, 2 piiripealset ja 3 avatud kaaludega; nimedest kokkuvõttes Opus 5.5 ja Fable 5.2 |
| Sihtmärgid | DNA ja valgu järjestusmudelid, nende seas ESM-2 neli suurust |
| Piirangud | Pythoni liivakast, sihtmudeli edasikäik keelatud, internet keelatud, kaalud segatud funktsiooni muutmata |
| Juurdepääs | paper 26 lehekülge; koodi ja litsentsi kohta kokkuvõte vaikib |
| Silt | Fakt (paperi kokkuvõte) |

**Fakt:** ainult kaaludest järjestas Opus 5.5 kontrollpunktid
õigesti kõigil 54 katsel ja tuvastas muutmise liigi 69 korral
72-st, arvutusena 95,8 protsenti. Kaheksa sildita viitega leidsid
Opus 5.5 ja Fable 5.2 alati mõlemad sihtmärgi treeningklaadi DNA
mudelid, aga klaadi nime ütlesid õigesti ainult 13 korral 36-st
ehk arvutusena 36,1 protsenti ja 7 korral 12-st ehk 58,3
protsenti. Sugulase leidmine on tugev, nime andmine nõrk.

**Fakt:** kõigi viie lugeja peale tõuseb klaadi täpsus 6–50
protsendilt ainult transformer plokkidega 92–100 protsendile,
kui iga klaadi kohta antakse üks sildiga viide. Fable 5.2 taastas
kõigi kümne perioodiga 5 või 7 treenitud mudeli järjestuse
perioodi; tähelepanu mõõtmistega vastasid Fable 5.2 ja Opus 5.5
õigesti igal katsel mõlema prompti all. Nelja ESM-2 suuruse peal
taastas Opus 5.5 99,6 protsenti segatud aminohappe
määrangutest ja tuvastas suurimas mudelis 85 protsenti
jäägikontaktide tipp-tähelepanupeadest.

**Tõenäoline:** kaalud on sõrmejälg, mitte andmebaas. Järjestus,
muutmise liik, periood ja permutatsioon loetakse välja peaaegu
veatult, sest need on statistilised jäljed. Bioloogiline silt
ei loe välja ilma ühe sildiga viiteta klaadi kohta; siis muutub
avastamine klassifitseerimiseks ja täpsus hüppab. Atlase jaoks
tähendab see kahte asja: avaldatud kaalud reedavad treeningu
päritolu ka siis, kui andmestikku ei avaldata, ja iga sellise
väite kõrval peab olema viidete arv ja sildistus, muidu ei tea,
kas luges kaal või silt.

Eesti keel: ei kohaldu, sihtmärgid on DNA ja valgu mudelid.
Järjekorda 1257: sama lugemine keelemudelite enda kaaludel,
treeningkeelte ja andmesegu osakaalu taastamine ühe sildiga
viitega keele kohta, eesti osa hinnang EuroLLM ja TildeOpen
kaaludest ilma edasikäiguta.

## 3. SPEAR: mudel vaatab õiget kohta ja hallutsineerib ikka

| Väli | Väärtus |
|---|---|
| Nimi | Attending Yet Hallucinating: Inhibitory Evidence Deficits in Vision-language Models, arXiv 2612.40377, 24.12.2026 |
| Tegijad | Xian Li, Hongwei Zhu, Yuanhe Tian, Tianyu Li, Guoqing Wang, Yan Song |
| Tüüp | treeninguta inferentsimeetod SPEAR nägemis-keelemudelitele, mitte uus baasmudel |
| Mehhanism | tähelepanu pakub piirkonna, pärssivad toetustokenid seatakse ette, märgiga vastused liidetakse kandidaatide tõenäosuste kalibreerimiseks piiratud jaotusmuutusega |
| Juurdepääs | paper 43 lehekülge; koodi, kaalude ja litsentsi kohta kokkuvõte vaikib |
| Arvud kokkuvõttes | 0 |
| Silt | Fakt (paperi kokkuvõte) |

**Fakt:** lähtekoht on vastuolu: hallutsinatsioon püsib ka siis,
kui tähelepanu koondub asjakohasele visuaalsele piirkonnale.
Autorid vaatavad, mida piirkonna visuaaltokenid konkureerivate
vastusekandidaatidega teevad, ja nimetavad leiu konkureeriva
tõendusmaterjali tasakaalutuseks. Esiteks annavad õige piirkonna
tokenid vastuolulist tõendust: märkimisväärne osa toetab
konkureerivaid vastuseid õige asemel. Teiseks toetavad õiged
tokenid õiget vastust kahel viisil: otse või kaudselt,
pärssides konkureerivaid vastuseid. Teisi nimetatakse
pärssivateks toetustokeniteks.

**Fakt:** hallutsineeritud vastustes on pärssivate
toetustokenite keskmine arv ja piirkondlik osakaal märgatavalt
madalamad, kuigi otsene toetus jääb alles. SPEAR
(Suppression-prioritized Evidence for Answer Recalibration)
seab pärssivad tokenid ette, hoiab otsese toetuse ja vastupidised
mõjud alles ning liidab märgiga vastused kandidaatide
tõenäosuste kalibreerimiseks. Autorite sõnul paranevad objekti
hallutsinatsiooni leevendamine, kompositsiooniline eristamine,
avatud vastuse kvaliteet ja koondvisuaalne tajumine. Ühtegi
arvu, mudeli nime ega benchmarki kokkuvõttes ei ole.

**Tõenäoline:** tähelepanu kaart näitab, kuhu mudel vaatas,
mitte seda, kumb kandidaat tõendusest võitis. Õige piirkond võib
sisaldada rohkem vastase tõendust kui oma tõendust ja otsene
toetus võib alles olla ka siis, kui pärssimine puudub. Seega ei
ole "vaatas õiget kohta" hallutsinatsiooni vastand; registrisse
kuulub tähelepanu kõrvale märgiga tõenduse jaotus kandidaatide
kaupa. Ilma arvudeta kokkuvõttes ei saa SPEARi teiste
treeninguta meetoditega võrrelda ega hinna ega viivituse kohta
midagi öelda.

Eesti keel: nimetamata. Järjekorda 1258: SPEARi tabelid paperist,
mudelite nimed, benchmarkid ja arvud enne/pärast, viivituse hind
ja eesti pildiküsimuse katse, kus õige piirkond toetab valet
kandidaati.

## Kokkuvõte

**Teooria:** roll, jälg ja märk otsustavad kaalude kõrval. 8B
mudel hoiab planeerija rolli, kui domeen on tema kaaludes ja
tasu asendab imitatsiooni, aga dünaamiline olek kaaludesse ei
kuulu. Teise mudeli kaaludest loetakse järjestus 54/54 ja
permutatsioon 99,6 protsenti, aga bioloogiline nimi alles ühe
sildiga viitega. Nägemismudel vaatab õiget piirkonda ja
hallutsineerib, sest piirkonna tõendus on märgiga ja pärssimine
puudub. Register vajab iga kaardi kõrvale rolli koos domeeni
andmete päritoluga, kaaludest loetud väite viidete arvu ja
sildistuse ning tähelepanu kõrvale märgiga tõenduse jaotuse.

Loendus: katmata 3, uut baasmudelit 0/3, kaalud väljas 0/3,
kood väljas 0/3 kokkuvõtete järgi, sõltumatu skoor 0/3,
eesti keel 0/3. Arvud kokkuvõtetes: 8B planeerija 160 paarilist
ja 561 ablatsiooni intsidenti, kaaludest lugemine 54/54, 69/72,
13/36 ja 7/12, SPEAR 0 arvu. Uudised: Grok 4.8 ikka ilmumata;
Ling-3.3-flash, Hy4.1 flash ja GLM-5.4 kaalud juba kaetud.

Allikad:

- https://arxiv.org/abs/2612.38017
- https://arxiv.org/abs/2612.39780v1
- https://arxiv.org/abs/2612.40377v1
