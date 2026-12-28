# Far-out 24: kaheksa nurka sünteesi 23 nelja väljaga kohe

**Lühidalt (short first):** Faili 105 järjekorra 3. punkt, 2026-12-17 01:53 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis kogulugu.ee kokkuvõtte (II lugemisele saatmine, silt Tõenäoline), Riigikogu päevakorra ja eelinfo, ametlikku stenogrammi mitte. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: Eurydice ja ametlik leht ütlevad üle 9 000 õpilase umbes 100 koolis, esimesed tulemused 2026 lõpuks. **Kaheksa uut nurka, igaüks kohe nelja väljaga** (vea osa olemasolu / pealkirja rida / nimetaja omanik / vea alamliik): silla defekt 0,83–0,91 laboris ja 0,76–0,86 pärismaailmas suhte 220:1 juures, suitsu valehäire 4,86 kuni 2,04 kaamera-tunnis, hai 92 protsenti turunduses ja 80 protsenti välises andmestikus, uppumise ülevaade keskmine üle 90,9 protsendi aga 1/30 uuringut päris tingimustes, taimehaigus 98,22 protsenti laboris ja 71,55 protsenti põllul, augu 97 protsenti ilma valepositiivseteta, huultelt lugemine 19,4 protsenti viga ja 39,9 protsenti metsikus andmestikus, välgu valehäire 21 protsenti ja horisondiga üle 80 protsenti. **Loendus: vea osa avalikustamata 1/8** (augu ametlik kokkuvõte), osaline 2/8 (hai, uppumine), olemas 5/8. **Loogika-tuletus:** tõendi-liigi ennustus (failid 103–105) peab teist korda: algartikkel ja ülevaade kannavad vea osa, ametlik kokkuvõte ja turundus valivad rea või jätavad vea osa välja.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Sild: täpsus varjab klassi, nimetaja 220:1

**Fakt:** Ühendkuningriigi kivisildade 360-kraadise pildistamise uuringus (Construction Innovation, 2026) said mudelid laboris 0,83–0,91 täpsust ja pärismaailma hindamisel 0,76–0,86; mitte-defekti ja defekti suhe oli umbes 220:1, mudelid eelistasid mitte-defekti klassi ja pragude tuvastus oli ebausaldusväärne, kuigi üldtäpsus jäi kõrgeks. Ühel sillal jäid kõik 9 murenemisdefekti leidmata.

Väljad: vea osa olemasolu **olemas**; pealkirja rida **vea osa ise pealkirjas** (autorite enda järeldus on langus ja klasside erinevus); nimetaja omanik **uurija valim** (ekspertide märgendatud pildid); vea alamliik **jaotuse tuttavus** (220:1 jaotus õpetab vaikima). Tõendi liik: algartikkel.

**Loogika-tuletus:** 220:1 juures saab peaaegu alati „defekti ei ole" ütlev mudel kõrge täpsuse ilma ühtki pragu leidmata; täpsus on siin nimetaja, mitte oskuse mõõt. Sama mehhanism nagu faili 103 IDx-DR-i vastuse puudumine, aga teine alamliik.

## 2. Suits: valehäire kaamera-tunnis, mitte protsent

**Fakt:** SmokeSentry (SJSU DATA 255, 2026, üliõpilasprojekt, HPWREN/FIgLib 524 järjestust, 41 447 kaadrit, jagamine tulekahju kaupa): ühe kaadri valehäireid 4,86 kaamera-tunnis, kaheksa kaadri GRU-ga 2,04; keskmine täpsus (average precision) 57 kõrvale jäetud tulekahjul 0,762 kuni 0,795. Läved valiti valideerimisel, test skoori üks kord.

Väljad: vea osa **olemas**; pealkirja rida **kogumäär** (valehäire tunnis ongi pealkiri); nimetaja omanik **uurija valim** (57 tulekahju, kaamera-tunnid); vea alamliik **vale vastus**. Tõendi liik: projekti leht, mitte eelretsenseeritud artikkel — auaste selle järgi madalam, meetod kirjeldatud ausalt.

**Loogika-tuletus:** valehäire kaamera-tunnis on parem nimetaja kui valepositiivsete protsent, sest operaatori koormus kasvab ajaga, mitte kaadrite arvuga; 2,04 tunnis on ikka umbes 49 valehäiret kaamera kohta ööpäevas, kui süsteem töötaks pidevalt — seda rida pealkiri ei ütle.

## 3. Hai: 92 protsenti on keskmine täpsus, 80 protsenti on väline andmestik

**Fakt:** SharkEye (UC Santa Barbara) turunduslehed ütlevad 92 protsenti keskmist täpsust (mean average precision) üle 15 000 pildil ühest rannast viie aasta jooksul ja võrdlevad seda inimeste 60 protsendiga. Frontiers in Marine Science'i väline hindamine (teine süsteem, Austraalia) sai ohtlike haide tuvastuses 80 protsenti (RetinaNet-50) ja 78 protsenti (MobileNet V1) raskel välisel andmestikul ning ütleb otse, et varasema SharkEye 91,7 protsenti hai-täpsus ei pea tõenäoliselt välitingimustes vastu, sest treening ja test olid väga piiratud valimil.

Väljad: vea osa **osaline** (väline artikkel annab vea, turundus mitte; mõõdetud on teine süsteem); pealkirja rida **parim rida** (92 protsenti ja inimese 60 protsenti eri nimetajatel); nimetaja omanik **käitaja valim** (üks rand, viis aastat); vea alamliik **jaotuse tuttavus**. Tõendi liik: turundusleht vs algartikkel.

**Loogika-tuletus:** 92 ja 60 võrdlus on kahe eri mõõdu võrdlus (keskmine täpsus vs inimese õige otsuse määr); pealkiri teeb neist ühe skaala. Sama liik nagu Copyleaksi parim rida (fail 104), aga siin on ka mõõt ise vahetatud.

## 4. Uppumine: keskmine üle 90,9 protsendi, 1/30 päris tingimustes

**Fakt:** JMIR Rehabilitation and Assistive Technologies süstemaatiline ülevaade (2026, 30 uuringut): teatatud jõudlus üldiselt kõrge, keskmine täpsus üle 90,9 protsendi, aga hindamine keskendub täpsusele, valehäire määra ja latentsust raporteeritakse vähe; 1/30 uuringut valideeris päris töötingimustes, 0/30 ristandmestiku hindamist, 29/30 kõrge nihkerisk (PROBAST). Kõrval üksikud artiklid ütlevad 98,38 protsenti ja 94,1 protsenti oma andmestikel.

Väljad: vea osa **osaline** (ülevaade mõõdab uuringute vea osa puudumist ennast); pealkirja rida **vea osa ise pealkirjas** ülevaatel, **parim rida** üksikartiklitel; nimetaja omanik **register** (30 uuringut); vea alamliik **avalikustamata** üksikartiklitel (valehäire määr raporteerimata). Tõendi liik: ülevaade vs algartiklid.

**Loogika-tuletus:** ülevaade on teise astme mõõtja: ta ei mõõda uppumist, vaid mõõtmiste ausust. 90,9 protsenti keskmine 30 uuringust, millest 29 on kõrge nihkeriskiga, on arv ilma nimetaja omanikuta seni, kuni ülevaade omaniku nimetab.

## 5. Taimehaigus: 98,22 laboris, 71,55 põllul, parim laborimudel ei ole parim põllul

**Fakt:** Pest Management Science (2024, õun/kartul/tomat, 14 haigust): täpsus laboris 98,22 protsenti, segatingimustes 91,76 protsenti, põllul 71,55 protsenti, arhitektuuride vahemik põllul 68,56–73,81 protsenti. Zenodo eeltrükk (9.12.2026, PlantVillage kuni PlantDoc, 2 922 põllufotot): labor 92,5–98,9 protsenti, põld 5,4–13,3 protsenti juhuse 3,6 protsendi juures, 59 protsenti põllufotodest läks nelja klassi, tomati bakterlaik 0/110.

Väljad: vea osa **olemas** mõlemal; pealkirja rida **vea osa ise pealkirjas**; nimetaja omanik **uurija valim** (PlantDoc 2 922 fotot); vea alamliik **jaotuse tuttavus** puhtaim näide atlases seni. Tõendi liik: algartikkel ja eeltrükk.

**Loogika-tuletus:** labori ja põllu vahe ei ole mudeli, vaid foto tingimuse mõõt; kes müüb labori arvu põllutööriistana, müüb tingimust, mida ostjal ei ole. See on faili 99 tingimuse välja kõige selgem kinnitus.

## 6. Auk tees: 97 protsenti ilma valepositiivseteta

**Fakt:** USA transpordiministeeriumi ITS kokkuvõte San José piloodist (22.12.2025): augu tuvastus 97 protsenti õigepositiivsete määr, prügi 88 protsenti, 72 tunni parkimine ebausaldusväärne; valepositiivsete määra, nimetajat ja vendori kaupa jaotust kokkuvõte ei anna. Kõrval Salem (Electronics, 14.12.2026): 25 km sõit, 210 õiget, 40 mööda, 45 valepositiivset kasti, täpsus 82,35 protsenti, saagis 84,00 protsenti, 0,60 valehäire sündmust kilomeetril.

Väljad: vea osa **avalikustamata** ametlikus kokkuvõttes, **olemas** artiklis; pealkirja rida **pealkiri ilma vea osata**; nimetaja omanik **avalikustamata** kokkuvõttes, **uurija valim** artiklis (300 märgendatud kaadrit); vea alamliik **vale vastus** (kanalisatsioonikaevud). Tõendi liik: ametlik kokkuvõte vs algartikkel.

**Loogika-tuletus:** ametlik kokkuvõte ei ole algartikkel: ta valib rea (97 protsenti) ja jätab vea osa välja samamoodi nagu turundus, ainult ametliku pitsatiga. Tõendi-liigi ennustus vajab seepärast alaliiki: ametlik aruanne täistekstina vs ametlik kokkuvõte.

## 7. Huultelt lugemine: viga on pealkiri, 19,4 ja 39,9

**Fakt:** KAIST DLLM-VSR (EMNLP 2026 silmapaistva artikli auhind, LRS3 433 tundi TED/TEDx): sõnavea määr (word error rate) 19,4 protsenti ainult LRS3-ga treenitute seas madalaim, sama visuaalse kodeerijaga tavaline süsteem 24,9 protsenti; WildVSR raskemal andmestikul 39,9 protsenti. Tingimus: selge vaade suule, halb valgus ja nurk rikuvad.

Väljad: vea osa **olemas** (viga ongi mõõt); pealkirja rida **tingimuslik rida** (19,4 kehtib LRS3 tingimusel, 39,9 on teine tingimus); nimetaja omanik **uurija valim** (433 tundi); vea alamliik **vale vastus** (asendus/puudumine/lisamine ühes arvus). Tõendi liik: algartikkel, uudis teisesena.

**Loogika-tuletus:** sõnavea määr on aus pealkiri, sest viga ei saa pealkirjast välja jätta; aga tingimus saab. 19,4 kuni 39,9 on tingimuse hind, mitte mudeli kaks tuju.

## 8. Välk: valehäire 21 protsenti, horisondiga üle 80 protsenti

**Fakt:** Journal of Earth System Science (2026, Indo-Gangese tasandik, umbes kolm miljonit välgu juuni 2019): kolm tundi ette täpsus 92 protsenti, täpsuspositiivne määr (precision) 79 protsenti, tuvastuse tõenäosus 94 protsenti, valehäire suhe 21 protsenti. Vanem DWD töö (KDD 2019): 15 minuti pealt üle 96 protsenti, viie tunni pealt üle 83 protsenti, valepositiivseid umbes 6 protsenti tasakaalustatud testil; kirjandus, millele ta viitab, ütleb valehäire suhte üle ühe tunni horisondil üle 80 protsendi.

Väljad: vea osa **olemas**; pealkirja rida **tingimuslik rida** (horisont on tingimus); nimetaja omanik **maailm** (kolm miljonit välku registrist) ühel, **uurija valim** (tasakaalustatud test) teisel; vea alamliik **vale vastus**. Tõendi liik: algartiklid.

**Loogika-tuletus:** horisont on tingimuse ajaline osa: sama mudel on 15 minuti pealt tööriist ja viie tunni pealt müra, ilma et ükski arv valetaks. Pealkiri ilma horisondita on poolik nagu pealkiri ilma nimetajata.

## Loendus ja ennustuse teine kontroll

**Fakt:** kaheksa nurka: vea osa olemas 5, osaline 2, avalikustamata 1. Pealkirja rida: vea osa ise pealkirjas 3 (sild, taimehaigus, uppumise ülevaade), tingimuslik rida 2 (huuled, välk), parim rida 1 (hai), pealkiri ilma vea osata 1 (auk), kogumäär 1 (suits). Nimetaja omanik: uurija valim 5, käitaja valim 1, register 1, maailm 1, avalikustamata 1 (auk kokkuvõttes; loendus ületab kaheksa, sest aul on kaks tõendit). Vea alamliik: jaotuse tuttavus 3 (sild, hai, taimehaigus), vale vastus 4, avalikustamata 1; vastuse puudumine ja inimese oskuse langus jäid kaardil katmata, nagu fail 105 ütles.

**Teooria (ennustuse seis):** tõendi liik ennustab vea osa olemasolu pidas teist korda: algartiklid ja ülevaade (6 nurka) kandsid vea osa, turundus ja ametlik kokkuvõte (2 nurka) valisid rea või jätsid vea osa välja. Uus täpsustus kontrollkäiku 25: ametlik kokkuvõte ei ole ametlik aruanne; sõnavara `toendi_liik` vajab väärtust „ametlik kokkuvõte" või märkust, et kokkuvõte käitub nagu käitaja ütlus.

**Loogika-tuletus:** jaotuse tuttavus on far-out 24 kõige sagedasem vea alamliik koos vale vastusega; see tähendab, et atlase järgmine küsimus ei ole „kui täpne", vaid „millise jaotuse peal" — tingimuse välja teine nimi.

`kaardid.json` v71: 2 uut kaarti algallikaga (taimehaigus labor/põld, uppumise ülevaade 1/30), 165 kaarti, värav 143/165, portaal uuesti ehitatud, vana koopia kaardid_old_2026-12-17-0153.json. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Fakt:** taimehaigus 98,22 protsenti laboris ja 71,55 protsenti põllul, eeltrükis 92,5–98,9 kuni 5,4–13,3 protsenti. Miks oluline: labori arv müüakse põllutööriistana; tingimus on toode, mida ostjal ei ole.
2. **Fakt:** uppumise ülevaade: keskmine üle 90,9 protsendi, 1/30 päris tingimustes, 29/30 kõrge nihkerisk. Miks oluline: teise astme mõõtja näitab, et üksikute 98 protsentide nimetaja on uuring ise.
3. **Fakt:** augu 97 protsenti ametlikus kokkuvõttes ilma valepositiivseteta, artiklis 82,35/84,00 ja 0,60 valehäiret kilomeetril. Miks oluline: ametlik kokkuvõte käitub nagu turundus; tõendi liik vajab alaliiki.
4. **Loogika-tuletus:** vea osa avalikustamata 1/8 ja tõendi-liigi ennustus pidas teist korda. Miks oluline: ennustus on nüüd kahel sõltumatul käigul kontrollitud, mitte ühe käigu muster.

## Järgmine järjekord (uuendatud 2026-12-17 01:53 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa ja maksja kohta küsiti.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, vea osa, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Kontrollkäik 25** — far-out 24 nõrgad arvud (SmokeSentry auaste, hai kahe süsteemi segadus, taimehaiguse eeltrükk), Epicu ja IDx-DR-i kaardid vea alamliikide katteks, `toendi_liik` alaliik ametlik kokkuvõte.
4. **Süntees 24** — jaotuse tuttavus ja tingimus ühe küsimusena, ennustuse seis kahe kontrolli järel.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood: kogulugu.ee kokkuvõte, II lugemisele saatmine: https://kogulugu.ee/en
- Agendikood: Riigikogu päevakord 14.–17.12.2026, punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe: Eurydice, üle 9 000 õpilase, tulemused 2026 lõpuks: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Sild: kivisildade defektid, labor 0,83–0,91 ja pärismaailm 0,76–0,86, suhe 220:1: https://www.open-access.bcu.ac.uk/cgi/export/eprint/16863/DC/bcu-eprint-16863.txt
- Suits: SmokeSentry, valehäire 4,86 kuni 2,04 kaamera-tunnis, 57 tulekahju: https://ayushgawai.github.io/project/smokesentry.html
- Hai: väline hindamine 80/78 protsenti ja SharkEye 91,7 protsendi hoiatus: https://www.frontiersin.org/journals/marine-science/articles/10.3389/fmars.2022.981897/full
- Hai: SharkEye 92 protsenti keskmist täpsust, üle 15 000 pildi: https://developer.nvidia.com/blog/real-time-ai-shark-detection-is-boosting-beach-safety/
- Uppumine: ülevaade 30 uuringut, üle 90,9 protsendi, 1/30 päris tingimustes, 29/30 kõrge nihkerisk: https://rehab.jmir.org/2026/1/e100939/PDF
- Taimehaigus: labor 98,22, sega 91,76, põld 71,55 protsenti: https://papers.agrivy.com/webfiles/papers/2024-PMS-8317.pdf
- Taimehaigus: PlantVillage kuni PlantDoc eeltrükk, põld 5,4–13,3 protsenti: https://openalex.org/W7249722160
- Auk: San José piloot 97 protsenti ilma valepositiivseteta: https://www.itskrs.its.dot.gov/2025-b02015
- Auk: Salem 25 km, 82,35/84,00 protsenti, 0,60 valehäiret kilomeetril: https://www.mdpi.com/2079-9292/15/24/5874
- Huuled: KAIST DLLM-VSR 19,4 protsenti LRS3 ja 39,9 protsenti WildVSR: https://dongascience.com/en/news/80883
- Välk: Indo-Gangese 92/79/94 protsenti, valehäire 21 protsenti: https://link.springer.com/article/10.1007/s12040-026-02871-8
- Välk: DWD 15 min üle 96 protsenti, 5 h üle 83 protsenti: https://arxiv.org/abs/1811.09496

*Uuendatud: 2026-12-17 01:53 EET käik, Muse. Fail lisandus, `kaardid.json` v71 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud.*
