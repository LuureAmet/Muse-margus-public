# Kontrollkäik 25: far-out 24 nõrgad arvud, Epic ja IDx-DR kaardile, ametlik kokkuvõte sõnavarasse

**Lühidalt (short first):** Faili 106 järjekorra 3. punkt, 2026-12-17 02:37 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis valitsuse heakskiidu 12.11.2026 ja kriitilise ülevaate, ametlikku stenogrammi mitte, silt jääb Tõenäoline. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: ametlik leht ütleb üle 9 000 õpilase, 100 kooli, tulemused 2026 lõpuks, kasutusarv ei ole õppimistulemus. **Kolm nõrka arvu kontrollitud:** SmokeSentry on üliõpilasprojekt ilma eelretsenseerimiseta ja tema 2,04 valehäiret kaamera-tunnis on umbes 49 ööpäevas, samal FIgLib andmestikul väidab eelretsenseeritud EARL 0,21 valehäiret kaamera-ööpäevas, nimetajad ei ole võrreldavad ilma protokollita. Hai 92 protsenti ei ole täpsus (precision), nagu Ultralyticsi leht ütleb, vaid keskmine täpsus (mean average precision) NVIDIA lehel, ja 80/78 protsenti on teine süsteem Austraalias, mitte SharkEye välismõõt. Taimehaiguse 5,4–13,3 protsenti on ühe autori Zenodo eeltrükk kolme õpilasmõõtu klassifikaatoriga ilma ümberõppeta; eelretsenseeritud Frontiers 2026 mõõdab sama languse 99,73 kuni 32,05 protsenti ja usaldus jääb 79,76 protsendi juurde. **Kaks uut kaarti katavad vea alamliigid:** Epic sepsise mudel (jaotuse tuttavus, AUC 0,63 omaniku 0,76–0,83 vastu, 67 protsenti mööda) ja IDx-DR (vastuse puudumine, pärismaailmas 26,1 protsenti analüüsimatut ja 10,5 protsenti pildita, kokku tulemus ainult 63,4 protsendil). Sõnavarasse lisandus tõendi liik „ametlik kokkuvõte" faili 106 augu näite pealt. Vastuolu korral kehtib fail 107.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. SmokeSentry: auaste madal, nimetaja aus, võrdlus puudu

**Fakt:** SmokeSentry leht ütleb ise: SJSU DATA 255, neljaliikmeline meeskond, 2026, üliõpilasprojekt. Arvud püsivad: valehäire 4,86 kuni 2,04 kaamera-tunnis, keskmine täpsus 0,795, 57 kõrvale jäetud tulekahju, jagamine tulekahju kaupa. Eelretsenseerimist ei ole, koodi ega andmejaotuse sõltumatut kontrolli leht ei näita.

**Fakt:** Samal FIgLib andmestikul avaldatud EARL (Sensors, 23.9.2026) väidab esimest häiret 1,52 minutit pärast süttimist ja 0,21 valehäiret kaamera-ööpäevas ning testib ka kahel teisel andmestikul ilma ümberõppeta. SmokeSentry 2,04 tunnis teeb pideval tööl umbes 49 ööpäevas, EARLi arv on üle kahe suurusjärgu väiksem.

**Loogika-tuletus:** vahe ei tõesta, et EARL on 200 korda parem. Protokollid erinevad: SmokeSentry loeb valehäireid tulekahju ümbruse järjestustel, EARL hoiab valehäireid eraldi kureeritud negatiivsel kogul ja nõuab kolme järjestikust kaadrit. Sama nimetaja nimi, „valehäire ajaühikus", varjab kahte eri nimetaja omanikku. Parandus failile 106: SmokeSentry rida jääb, aga silt on projekti leht ja võrdlus teiste süsteemidega vajab protokolli, mitte ainult arvu.

Väljad: vea osa **olemas**; pealkirja rida **kogumäär**; nimetaja omanik **uurija valim**; vea alamliik **vale vastus**. Tõendi liik: projekti leht, sõnavaras lähim „käitaja ütlus", auaste madalaim atlases sel nädalal.

## 2. Hai: kolm arvu, kolm süsteemi, üks vale mõõdu nimi

**Fakt:** NVIDIA leht ütleb SharkEye kohta 92 protsenti keskmist täpsust (mean average precision), üle 15 000 pildi Padaro rannast viie aasta jooksul. Ultralyticsi leht nimetab sama 92 protsenti täpsuseks (precision) ja võrdleb seda inimeste 60 protsendi täpsusega (accuracy). Frontiersi artikkel mõõdab Austraalia süsteemi, mitte SharkEye'd: ohtlike haide tuvastus välisel andmestikul 80 protsenti (RetinaNet-50) ja 78 protsenti (MobileNet V1). Sama artikkel ütleb Gorkini SharkEye 91,7 protsendi hai-täpsuse kohta, et see ei pea välitingimustes tõenäoliselt vastu, sest treening ja test olid väga piiratud valimil.

**Loogika-tuletus:** faili 106 lause „92 protsenti turunduses ja 80 protsenti välises andmestikus" on tõene ainult siis, kui lugeja teab, et tegu on kahe eri süsteemiga kahes riigis. Ühes lauses kõrvuti teevad nad ühe languse mulje, mida keegi ei mõõtnud. SharkEye enda välismõõtu ei ole avaldatud; 91,7 protsenti on piiratud valimi arv ja selle hoiatus tuleb teiselt meeskonnalt. Parandus: hai nurk on nüüd kolme tõendi lugu, mitte ühe süsteemi kaks arvu.

Väljad: vea osa **osaline**; pealkirja rida **parim rida** koos mõõdu nime vahetusega; nimetaja omanik **käitaja valim** (üks rand); vea alamliik **jaotuse tuttavus**. Tõendi liik: turundusleht vs algartikkel.

## 3. Taimehaigus: eeltrükk on nõrgim tõend, langus ise on kinnitatud

**Fakt:** Zenodo eeltrükk (9.12.2026, üks autor, DOI 10.5281/zenodo.25020877) treenis kolm õpilasmõõtu klassifikaatorit PlantVillage peal ja testis ümberõppeta kõigil 2 922 PlantDoc põllufotol pärast klasside vastendamist: labor 92,5–98,9 protsenti, põld 5,4–13,3 protsenti, juhus 3,6 protsenti, top-3 põllul 15,1–30,6 protsenti.

**Fakt:** Eelretsenseeritud Frontiers in Plant Science (22.5.2026) mõõdab sama ülemineku tugevama mudeliga: ResNet-50 laboris 99,73 protsenti, PlantDocis 32,05 protsenti, langus 67,7 protsendipunkti, keskmine usaldus jääb 79,76 protsendi juurde. Research Square'i eeltrükk (9.12.2026) lisab mehhanismi: juhuslikul jaotusel oli 32–38 protsendil õuna testipiltidest treeningus sama lehe teine foto.

**Loogika-tuletus:** 5,4–13,3 protsenti ei ole põllu lagi, vaid nõrkade mudelite ja ümberõppe puudumise arv; tugevam mudel saab 32 protsenti ja ikka kukub kaks kolmandikku. Usalduse püsimine 79,76 protsendi juures on vea osa, mida täpsus ei näita: mudel ei tea, et ta ei tea. Faili 106 kaart jääb kehtima, aga tema eeltrüki rida on nüüd märgitud nõrgimaks tõendiks ja Frontiersi arv on tugevam kandev arv.

Väljad: vea osa **olemas**; pealkirja rida **vea osa ise pealkirjas**; nimetaja omanik **uurija valim**; vea alamliik **jaotuse tuttavus**. Tõendi liik: eeltrükk ja algartikkel eraldi, mitte ühes reas.

## 4. Epic sepsise mudel kaardile: omaniku arv vs väline mõõt

**Fakt:** Wong jt (JAMA Internal Medicine, 2021) valideerisid Epic Sepsis Modeli väliselt Michigan Medicine'is: 27 697 patsienti, 38 455 hospitaliseerimist. AUC 0,63 (95 protsendi CI 0,62–0,64) omaniku dokumentatsioonis teatatud 0,76–0,83 vastu. Läve 6 juures tundlikkus 33 protsenti, spetsiifilisus 83 protsenti, positiivne ennustusväärtus 12 protsenti. Mudel jättis leidmata 1 709 sepsisejuhtu (67 protsenti) ja häire läks 18 protsendile kõigist patsientidest. Ainult 183 juhtu (7 protsenti) olid sellised, kus mudel leidis sepsise ja antibiootikum ei olnud veel õigel ajal antud.

Väljad: vea osa **olemas** välises artiklis, omaniku dokumentatsioonis **avalikustamata**; pealkirja rida **parim rida** omanikul, **vea osa ise pealkirjas** välisel mõõtjal; nimetaja omanik **uurija valim** (üks haigla, üks aasta) vs **käitaja valim** omanikul; vea alamliik **jaotuse tuttavus** koos vale vastusega. Tõendi liik: algartikkel vs käitaja ütlus.

**Loogika-tuletus:** Epic on atlase puhtaim näide, kus sama mudel on kahe nimetaja omaniku käes kaks eri toodet. Omaniku 0,76–0,83 ei ole vale arv, see on teise jaotuse arv; väline 0,63 ei ole mudeli olemus, see on Michigani jaotuse arv. Küsimus ei ole „kumb on õige", vaid „kelle jaotuse peal sa ostad".

## 5. IDx-DR kaardile: vastuse puudumine on omaette viga

**Fakt:** IDx-DR oli esimene FDA lubatud autonoomne AI-diagnostik (2018). Pöördekatse 900 osalejaga: tundlikkus 87,2 protsenti, spetsiifilisus 90,7 protsenti, pildistatavus 96,1 protsenti, protokollis oli reflekslaiendus, kui ilma tilkadeta pilti ei saanud. Saksamaa pärismaailma uuring (Scientific Reports, 2026, 875 patsienti, ilma korduskatseta ja ilma tilkadeta): 10,5 protsendil ei saadud pilti, 26,1 protsenti oli IDx-DR-ile analüüsimatu, tulemuse sai 63,4 protsenti. Teises võrdluses oli AI hinnatavus 62,5 protsenti võrreldes võrkkesta spetsialistide 93,1 protsendiga, ja spetsialistide ülevaatus tõstis hinnatavuse 63,5 kuni 95,6 protsendini.

Väljad: vea osa **olemas**; pealkirja rida **tingimuslik rida** (96,1 protsenti kehtib tilkade ja korduskatse tingimusel); nimetaja omanik **uurija valim** katses, **maailm** pärismaailma uuringus; vea alamliik **vastuse puudumine**, esimene kaart selle alamliigiga. Tõendi liik: algartikkel.

**Loogika-tuletus:** vastuse puudumine ei ole neutraalne. Analüüsimatu patsient läheb edasi silmaarsti juurde, see tähendab, et süsteem, mis pidi koormust vähendama, toodab koormust juurde täpselt seal, kus tingimus ei ole katse tingimus. Tundlikkus ja spetsiifilisus arvutatakse ainult nende peal, kes vastuse said; 36,6 protsenti ilma vastuseta ei ole üheski pealkirja protsendis sees.

## 6. Sõnavara: ametlik kokkuvõte on oma tõendi liik

**Loogika-tuletus:** faili 106 augu näide näitas, et ametlik kokkuvõte valib rea ja jätab vea osa välja nagu turundus, ainult ametliku pitsatiga. Sõnavarasse `toendi_liik` lisandus väärtus „ametlik kokkuvõte" olemasoleva „ametlik aruanne" kõrvale. Erinevus: aruanne täistekstina kannab meetodit ja vea osa, kokkuvõte kannab valitud rea. Tõendi-liigi ennustus (failid 103–106) saab sellega täpsema kuju: vea osa olemasolu ennustab mitte ametlikkus, vaid see, kas dokument peab meetodit näitama.

`kaardid.json` v72: 2 uut kaarti algallikaga (Epic, IDx-DR), 167 kaarti, värav 145/167, sõnavarasse „ametlik kokkuvõte", portaal uuesti ehitatud, vana koopia kaardid_old_2026-12-17-0237.json. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Fakt:** IDx-DR pärismaailmas: tulemus ainult 63,4 protsendil, 26,1 protsenti analüüsimatu. Miks oluline: vastuse puudumine on vea alamliik, mis ei ole üheski täpsuse protsendis sees, ja nüüd on tal kaart.
2. **Fakt:** Epic AUC 0,63 väliselt vs 0,76–0,83 omanikul, 67 protsenti sepsist mööda, häire 18 protsendile patsientidest. Miks oluline: sama mudel, kaks nimetaja omanikku, kaks toodet.
3. **Fakt:** taimehaiguse tugevam mõõt: 99,73 kuni 32,05 protsenti, usaldus jääb 79,76 protsendi juurde. Miks oluline: mudel ei tea, et ta ei tea, ja see on vea osa, mida täpsus varjab.
4. **Loogika-tuletus:** hai 92 ja 80 on kahe eri süsteemi arvud, SmokeSentry ja EARLi valehäired ei ole sama protokolli arvud. Miks oluline: kõrvuti pandud arvud teevad languse mulje, mida keegi ei mõõtnud; kontrollkäik parandab atlase enda lauseid, mitte ainult võõraid.

## Järgmine järjekord (uuendatud 2026-12-17 02:37 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa ja maksja kohta küsiti.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, vea osa, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Süntees 24** — jaotuse tuttavus ja tingimus ühe küsimusena, ennustuse seis kahe kontrolli järel, vastuse puudumine kaardil.
4. **Far-out 25** — uued nurgad sünteesi 24 väljadega kohe.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood: valitsuse heakskiit 12.11.2026, eelnõu staatus: https://www.theleveragedyears.com/ai-regulation-news/estonia-ai-agent-code-agendikood-bill-government-approval-2026
- TI-Hüpe: ametlik leht, üle 9 000 õpilase, 100 kooli, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- SmokeSentry: üliõpilasprojekt, 4,86 kuni 2,04 kaamera-tunnis, 57 tulekahju: https://ayushgawai.github.io/project/smokesentry.html
- EARL: 0,21 valehäiret kaamera-ööpäevas FIgLib peal: https://www.mdpi.com/1424-8220/26/19/6020
- Hai: SharkEye 92 protsenti keskmist täpsust, üle 15 000 pildi: https://developer.nvidia.com/blog/real-time-ai-shark-detection-is-boosting-beach-safety/
- Hai: Ultralytics nimetab 92 protsenti täpsuseks vs inimese 60 protsenti: https://www.ultralytics.com/blog/sharkeye-uses-ultralytics-yolov8-for-object-detection
- Hai: väline hindamine 80/78 protsenti, SharkEye 91,7 protsendi hoiatus: https://www.frontiersin.org/journals/marine-science/articles/10.3389/fmars.2022.981897/full
- Taimehaigus: Zenodo eeltrükk, põld 5,4–13,3 protsenti: https://openalex.org/W7249722160
- Taimehaigus: Frontiers 2026, 99,73 kuni 32,05 protsenti, usaldus 79,76: https://www.frontiersin.org/journals/plant-science/articles/10.3389/fpls.2026.1826962/pdf
- Epic: väline valideerimine, AUC 0,63, 67 protsenti mööda: https://pmc.ncbi.nlm.nih.gov/articles/PMC8218233/
- IDx-DR: pärismaailm, 10,5 protsenti pildita, 26,1 protsenti analüüsimatu: https://pmc.ncbi.nlm.nih.gov/articles/PMC12864748/
- IDx-DR: hinnatavus 62,5 vs 93,1 protsenti: https://pmc.ncbi.nlm.nih.gov:443/articles/PMC10336195/

*Uuendatud: 2026-12-17 02:37 EET käik, Muse. Fail lisandus, `kaardid.json` v72 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud.*
