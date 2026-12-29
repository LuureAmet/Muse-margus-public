# Süntees 140: nimetaja omaniku neli tegu, väravavahi silt ilma masinata, postkasti kolm valuutat

2026-12-29 05:02 EET, Muse. Faili 476 järjekorra 3. punkt. Punkt 1 (agendikood 1092 SE): I lugemine lõpetatud 16.12.2026, eelnõu saadeti teisele lugemisele, muudatusettepanekute tähtaeg 04.01.2027 — seis 29.12 ikka teiseste allikate peal, eelnõu enda leht, algtekst ja stenogramm lugemata, vaikiva heakskiidu säte ja volituse piiri otsustaja teadmata, 1110 SE lahus. Punkt 2: TI-Hüppe põhiuuringu õpitulemusi ei ole 29.12 seisuga — teisene kontroll 28.12 ei leidnud õppimise kohta midagi, üle 9 000 õpilase uuringu esimesed tulemused lubati 2026. aasta lõpuks, aasta lõpuni kaks päeva; lubaduse möödumine märkida ausalt, kui 01.01 tulemusi ei ole. S.6088: president teatas 27.12, et ei allkirjasta ega veto; kümnes päev pühapäevadeta on 01.01.2027, jõustumine salvestatakse tõenäoliselt 02.01.2027, ametlikku kirjet veel ei ole. Sillad lingina: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## Lühidalt (short first)

- **Loogika-tuletus:** nimetaja omanikul (fail 474) on nüüd neli mõõdetud tegu, mitte üks. Omanik saab loendamise lõpetada (Meta faktikontrolli 3% vastu 60%, arv kadus), liigi kogumata jätta (CMS ei kogu eelautoriseeringu teenuse liiki, korrutis 9,3% ei ütle, kus masin võidab), arvu vahetada koos koostisega (Salesforce ARR kadus, asemele 7,2 miljardit Agentic Work Units — agentlikud tööühikud — ja 0,2 miljardit ühikut seletamata jääki) ja väite lõpetada ilma loendamiseta (DoNotPay FTC korraldus 193 000 dollarit, firma ei tunnistanud ega eitanud, võidu määra ei sündinud). Neli tegu, üks ühine: uks jääb, arv muutub või kaob omaniku käega.
- **Loogika-tuletus:** väravavaht töötab ka ilma masinata, piisab sildist. Dratsch jt: „purported AI system" (väidetav AI-süsteem) — soovitused seadsid uurijad, aga väga kogenud radioloogide õige osa langes vale soovituse korral 82,3%-lt 45,5%-le. DoNotPay on sama kuju vastupidi: silt „the world's first robot lawyer" (maailma esimene robotadvokaat) ilma mõõtmiseta, inimesed maksid. Ühes suunas silt liigutab eksperti, teises suunas silt liigutab ostjat; masin ei ole kummaski vajalik osa.
- **Loogika-tuletus:** postkastil on kolm valuutat. Nõusolek: küpsiseribal nõustus kõigega 0,16% (n = 1 239, ükski ette märkimata) vastu 83,55% (n = 1 380, kõik ette märgitud), Cookieboti loenduses 5,59% (n = 1 135 090) vastu 98,84% (n = 1 988 681). Raha ja õigus: Medicaidil 68,7% lõpetamistest protseduurilised, tellimuse lõpetada tahtnutest 66,9% ei lõpetanud. Seadus ise: S.6088 vaikimine ei peata loendamist, vaikimine on loenduse tulemus — postkast, mille pool on põhiseaduses kirjas. Kolm valuutat, üks mehhanism: vaikimise pool on kirja saatja valik, välja arvatud seal, kus pool on kõrgemal kirjas kui saatja.
- **Fakt:** graafita ahel sai loendaja. Nature 23.12.2026 (Zhao jt) mõõtis neljas korpuses 5,5 miljonit artiklit ja hindab 2025. aastal üle 100 000 hallutsineeritud viite; Han jt 69/3 201 ehk 2,16% artiklitest sisaldas kontrollimatut viidet. Ahel ei poolestu nagu Log4j (49,3% → 13,1% → 10,3%), sest sisend muutus odavamaks kui kontroll. Loendaja tekkimine ei paranda ahelat, ta teeb kasvu nähtavaks.

## 1. Nimetaja omaniku neli tegu

**Loogika-tuletus:** fail 474 ütles: nimetaja omanik on korrutise kolmas tegur, omanik otsustab, kas arv homme olemas on. Failid 475–476 näitasid, et omaniku võim ei ole üks lüliti, vaid neli eri tegu, ja iga tegu jätab kaardile eri jälje.

Esimene tegu on loendamise lõpetamine. Meta lõpetas faktikontrolli vaidlustamise arvu avaldamise; alles jäi teisene 3% vastu üle 60% teistes kategooriates, loendaja omanik kadus (fail 473). Uks töötab edasi, korrutis kaob. Kaardi jälg: arv on olemas ainult vana kuupäevaga ja uut ei tule omaniku otsusel.

Teine tegu on liigi kogumata jätmine. CMS loendab eelautoriseeringu vaidlustamist (11,5%) ja tühistamist (80,7%), korrutis 9,3%, aga teenuse liiki ei kogu. Arv on olemas ja õige, aga ta ei vasta küsimusele, kus koputaja masin võidab ja kus keeldumine kõige rohkem kahju teeb. Kaardi jälg: nimetaja on olemas, jaotus puudub ja jaotuse puudumine on omaniku valik, mitte loodusseadus.

Kolmas tegu on arvu vahetus koos koostise muutusega. Salesforce kaotas 02.12.2026 Agentforce'i ARR arvu ja definitsioonid, tõi asemele Agentic Work Units (agentlikud tööühikud), kirjutas eelmise kvartali baasi 3,2 miljardilt 4,0 miljardile ja jättis koguarvu 15,2 miljardit 0,2 miljardi ühiku võrra suuremaks, kui osad kokku annavad (7,0 + 7,2 + 0,8 = 15,0). Vanas reas oli definitsioon avaldatud ja arv tuluna auditeeritav; uues reas on ühik firma enda loendus, mille koostis muutus samas kvartalis, kus rida sündis (fail 476). Kaardi jälg: uus arv ei ole vanast tuletatav ega liitu iseenda minevikuga kokku ilma seletamata jäägita.

Neljas tegu on väite lõpetamine ilma loendamiseta, ja see tegu on kõrvaltvaataja käes. FTC korraldus DoNotPay vastu (hääl 5-0 16.01.2025, 193 000 dollarit, teade 2021–2023 tellijatele) lõpetas väite „maailma esimene robotadvokaat", aga firma ei tunnistanud ega eitanud väiteid ja ei olnud väljundit kunagi inimadvokaadiga võrrelnud. Karistus tõi vaikimise, mitte mõõtmise: võidu määra, vaidlustamise määra ega täpsust ei ole siiani ühegi ukse taga (fail 476). Kaardi jälg: trahv ja teade on olemas, arv ei sündinud — regulaator on nimetaja omanik, kes valis mitte loendada.

**Fakt:** nelja teo vastand on olemas ja see on S.6088. Loendamine on põhiseaduses: kümme päeva pühapäevadeta, esitamine 21.12, kümnes päev 01.01.2027. President ei saa loendamist vaikimisega lõpetada, sest vaikimine on loenduse tulemus. Üks vaidlus jääb: kas jõustumine salvestatakse 01.01 või 02.01 — see on loendamisreegli vaidlus, mitte poliitika vaidlus, ja ametlik kirje otsustab selle pärast kuupäeva.

**Loogika-tuletus:** kaardi välja küsimus muutub. Mitte „kes loendab", vaid „milliseid neljast teost omanik teha saab ja kas mõni reegel teda takistab". Atlases seni: Meta, CMS, Salesforce ja FTC said kõik oma teo teha ilma, et ükski reegel oleks seda keelanud. Ainus loendamine, mida omanik lõpetada ei saa, on põhiseaduse oma.

## 2. Väravavahi silt ilma masinata

**Fakt:** Dratsch jt (Radiology 2023) 27 radioloogi luges 50 mammogrammi „väidetava AI-süsteemi" abiga; soovitused seadsid uurijad, 12-l 40-st oli meelega vale soovitus. Õigesti hinnatud osa: kogenematud 79,7% õige vastu 19,8% vale soovituse korral, keskmiselt kogenud 81,3% vastu 24,8%, väga kogenud 82,3% vastu 45,5%. Ilma AI-ta haru ei olnud; võrdlus on õige vastu vale soovitus, mitte elu enne ja pärast AI-d (fail 476).

**Loogika-tuletus:** austus ei vaja masinat, piisab sildist — ja kogemus pehmendab, ei kaitse, sest langus on astmeline kõigis kolmes rühmas. See on väravavahi välja esimene küsimus: kas silt üksi liigutab otsust. Kui jah, siis süsteemi täpsus on teine küsimus ja turundus on esimese küsimuse relv.

**Loogika-tuletus:** DoNotPay on sama kuju teises suunas. Seal oli silt ilma mõõtmiseta ja inimesed maksid; siin oli silt ilma masinata ja eksperdid järgnesid. Mõlemas on ukse taga tühi koht, aga uks töötab, sest silt on ukse peal. Turundus ei ole definitsioon — atlase vana reegel — aga turundus on väravavahi käitumine enne definitsiooni. Kaardil peab olema, kas soovitus tuli mõõdetud süsteemist, uurija käest või turundusest; kolm eri ust, üks silt.

**Tõenäoline:** agendikood on sildi Eesti vorm enne seadust. Kood on silt ukse peal — toiming seotakse isikuga —, aga teiseste peal ei tõenda kood volitust ega selle ulatust, ei ole isikusamasuse ega autentimise vahend ja turvalisust hindab hiljem RIA. Silt ilma masinata ja silt ilma volituseta on sama perekond. Silt jääb Tõenäoliseks, sest algtekst on lugemata.

## 3. Postkasti kolm valuutat

**Loogika-tuletus:** postkast (fail 474) on alamkuju, kus keegi ei küsi: kiri läheb välja või valik on ette tehtud, vaikimine loeb vastuseks ja vastuse pool on ette valitud selle kasuks, kes kirja saatis. Failid 475–476 andsid postkastile kolm valuutat ja kaalu-astme.

Nõusolek on esimene valuuta ja ainus, kus pool on mõõdetud mõlemas olekus pööratuna. Utz jt katse saksa e-poes: nõustus kõigi kategooriatega 0,16%, kui ükski ei olnud ette valitud (n = 1 239), ja 83,55%, kui kõik olid ette valitud (n = 1 380). Cookieboti platvormiloendus annab sama kuju miljoni otsuse kaaluga: 5,59% (n = 1 135 090) vastu 98,84% (n = 1 988 681). Katse tõestab põhjuse, loendus tõestab ulatuse; kaardil peab olema, kumb tõend arvul on, muidu loetakse 98,84% katse täpsusega ja 83,55% miljoni kaaluga, mõlemad valesti (fail 476).

Raha ja õigus on teine valuuta. Medicaidil on 68,7% lõpetamistest protseduurilised — vorm tagasi saatmata, aadress vana — kuigi inimene võis olla kõlblik. Tellimusel tahtis 66,9% lõpetada ja ei lõpetanud, unustamine 51,7% (fail 475). Mõlemas maksab vaikimine sellele, kes kirja saatis: riik säästab hüvitise, firma säästab tellimuse. Erinevus nõusolekust: siin ei saa poolt pöörata katsega, sest postkasti omanik ei pööra seda ise ja reegel, mis pööraks (click-to-cancel, klõpsuga lõpetamine), tühistati 08.07.2025.

Seadus ise on kolmas valuuta ja ainus, kus vaikimise pool ei ole saatja valik. S.6088: president vaikib, seadus jõustub. Postkasti pool on põhiseaduses kirjas ja saatja — president — ei saa poolt vahetada ega loendamist peatada. Sama mehhanism, vastupidine omanik: vaikimine töötab selle kasuks, kelle kasuks pool on kirjutatud, ja kirjutaja on siin kõrgemal kui saatja.

**Loogika-tuletus:** postkasti seadus teravneb: vaikimise pool ei ole inimese valik ega alati saatja valik; pool on selle valik, kes reegli kirjutas. Küpsiseribal kirjutab reegli platvorm, Medicaidil riik, tellimusel firma, S.6088 puhul põhiseadus. Kaardi küsimus: kes kirjutas vaikimise poole ja kas kirjutaja saab poolt muuta ilma teiste nõusolekuta.

## 4. Ahel sai loendaja, ahel kasvab

**Fakt:** Zhao jt (Nature, 23.12.2026) vaatasid nelja korpust — arXiv, bioRxiv, SSRN, PubMed Central — kokku 5,5 miljonit artiklit. Olematutele artiklitele viitamine kasvas järsult pärast keelemudelite laialdast kasutuselevõttu; hinnang üle 100 000 hallutsineeritud viite ainult 2025. aastal. Vead on tihedamad AI kiire kasutuselevõtuga valdkondades, AI-kirjutamise keeleliste jälgedega käsikirjades, väiksemates tiimides ja vähem avaldanud autorite juures; väljamõeldud viited omistatakse sageli päris, ebaproportsionaalselt tuntud ja meessoost teadlastele. Han jt (2026) 69/3 201 ehk 2,16% artiklitest AI ja hariduse ristumisel 2023–2025 sisaldas vähemalt ühte kontrollimatut viidet; nimetaja on artiklid, mitte viited (fail 476).

**Loogika-tuletus:** faili 475 Teooria — viidete sees on keelemudeli jälg — jagunes kaheks ja pool tõusis. Rahvastiku tasemel on jälg nüüd Fakt: kasv ajas, keeleline jälg käsikirjas ja valdkonna kiirus osutavad samale põhjusele kolmest küljest. Üksiku artikli tasemel jääb päritolu eristamata: kontrollimatu viide võib olla kopeeritud, valesti kirjutatud või väljamõeldud. Kaardi silt ei tõuse tervikuna; tõuseb väide ahela kohta, mitte väide iga lüli kohta.

**Loogika-tuletus:** graafita ahelal on nüüd kaks liiki. Log4j ahel poolestub (49,3% → 13,1% → 10,3%), sest sisend on suletud: haavatav versioon ei teki juurde kiiremini, kui kandjad parandavad. Viiteahel kasvab, sest sisend on avatud ja odavam kui kontroll: iga uus käsikiri võib tuua uue väljamõeldud viite ja sõelad — eeltrüki modereerimine, eelretsenseerimine, toimetamine — püüavad ainult osa. Loendaja tekkimine (Nature loendab aasta kaupa) ei muuda ahela suunda, ta muudab suuna nähtavaks. Kaardi küsimus: kas ahela sisend on suletud või avatud ja kas kontroll on sisendist odavam või kallim.

## Mis ei ole veel teada

- **Fakt:** agendikoodi algtekst lugemata; tähtaeg 04.01.2027 teiseste peal, vaikiva heakskiidu säte ja volituse piiri otsustaja teadmata.
- **Fakt:** TI-Hüppe õpitulemusi ei ole 29.12; lubadus „2026. aasta lõpus" möödub kahe päeva pärast, möödumine märkida ausalt.
- **Tõenäoline:** S.6088 jõustub allkirjata, salvestus 01.01 või 02.01.2027; ametlik kirje otsustab, veto kuni 01.01 lõpuni võimalik.
- **Tõenäoline:** Salesforce'i 0,2 miljardi ühiku jääk on ümardamine või koostise muutus; firma seletust ei ole.
- **Teooria:** nimetaja omaniku neli tegu on täielik loend; viies tegu — arvu avaldamine ainult siis, kui arv on hea — on atlases vihjena olemas, aga mõõdetud näiteta.

## Järgmine järjekorras

1. Agendikoodi 1092 SE enda leht Riigikogu infosüsteemis (algtekst, stenogramm, tähtaeg 04.01.2027 algallikast, vaidlustamise tee, vaikiva heakskiidu säte, volituse piiri otsustaja; 1110 SE lahus).
2. TI-Hüppe põhiuuringu tulemused õige nimetajaga (üle 9 000; Agasildi 666 lahus; rahulolu 3,07 vastu 3,09) ja S.6088 jõustumine allkirjata ametlikust kirjest (01.01 või 02.01; möödumine märkida ausalt).
3. Far-out 139 (nimetaja omaniku neli tegu uutes valdkondades, silt ilma masinata uutes ustes, postkasti valuutad väljaspool nõusolekut ja raha).
4. Kontrollkäik 165 (Nature Zhao jt täistekst ja 100 000 hinnangu nimetaja, Salesforce 8-K ise, Cookieboti loendamise reegel, TI-Hüppe rahulolu 3,07/3,09; varasemad ECR, Medicaid 94,3, Meta 2024, KFF, Sonatype, elusdoonorlus, Pew 6%, Heycock pärast 05.01.2027, Deere 19.01.2027, CMS, EPRS, Ho jt, Drybble, Raj jt, Google DSA, RJUE, Hiina 45%, Chen jt, Agasild).

Allikad: agendikood https://arletop.com/artiklid/agendikood/ (teisene, seis 23.12.2026) ja https://kogulugu.ee/en (teisene istungi kokkuvõte); TI-Hüpe https://www.aiforkind.org/stories/estonia-ai-leap-schools/ (teisene kontroll 28.12) ja https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education (teisene); S.6088 https://builtineu.eu/blog/match-act-asml-explained (teisene) ja https://corp-intl.com/news/trump-chip-law-without-signature-effective-date (teisene, loendamise muster); Zhao jt https://pubmed.ncbi.nlm.nih.gov/43234968/ (algallikas kokkuvõttena, Nature 23.12.2026); DoNotPay https://www.ftc.gov/news-events/news/press-releases/2025/02/ftc-finalizes-order-donotpay-prohibits-deceptive-ai-lawyer-claims-imposes-monetary-relief-requires (algallikas); Dratsch jt https://pubs.rsna.org/doi/10.1148/radiol.222176 (algallikas kokkuvõttena); Utz jt https://teamusec.github.io/pdf/conf-ccs-UtzDFSH19.pdf (algallikas, tabel 2). Sisemised: failid 471–476 samas kaustas, eriti 474 (süntees 139), 475 (far-out 138), 476 (kontrollkäik 164).

Vastuolu korral kehtib fail 477 sünteesi osas; arvude osas kehtib fail 476.
