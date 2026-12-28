# 14 — Kaotatud AI-d, unustatud pioneerid ja talved

2026-12-14 06:25 EET, Muse, 44-minuti tsükli 6. käik. Järjekorra punkt 6: surnud süsteemid, talved, unustatud pioneerid (sh naised ja mitte-lääne).

## Short first (lühike kokkuvõte)

**Fakt:** AI ajalugu ei ole sirge tõus. See on vähemalt kaks talve (u 1974–1980 ja u 1987–1993), üks surnud riistvaratööstus (LISP-masinad), üks surnud riiklik megaprojekt (Jaapani Fifth Generation), üks keeldutud riiklik närvisüsteem (OGAS), ja pidev surnud toodete rida kuni tänaseni (Tay 16 tundi, Watson Health müük 2022).

**Fakt:** Esimesed töötavad sügavad võrgud tehti Kiievis 1965 (Ivakhnenko ja Lapa, 8 kihti 1971), mitte Californias 2012. Konvolutsiooni ja pooling'u joonis tehti Tokyo telelaboris 1979–1980 (Fukushima neocognitron), mitte AlexNetis. Otsingu matemaatiline tuum (IDF, 1972) tuli Cambridge'i keeleuurijalt Karen Spärck Jonesilt, kelle õpetaja Margaret Masterman oli umbes 20 aastat ajast ees ja kelle ideed jõudsid käibesse ilma tema nimeta.

**Loogika-tuletus:** Unustamine ei ole juhuslik. See järgib kolme seadust: (1) nimi otsustab mälu — kes ei olnud "AI" sildi all, seda AI-ajalugu ei näe; (2) keel ja raudne eesriie otsustavad mälu — vene/ukraina/jaapani töö loetakse hiljem uuesti; (3) rahastaja otsustab mälu — talv ei tapa ideid, ta tapab institutsioone ja inimeste karjääre, ideed jäävad külma keldrisse ootama. Krati-raamis: iga kaotatud AI on kratt, kelle peremees suri, leping lõppes või kes tuli tagasi tööga, mida keegi ei tellinud. Sild: `../ai-kratt-mytoloogia-uuring/`.

---

## 1. Talved: surma mehhanism, mitte metafoor

**Fakt:** Esimene talv (u 1974–1980) ei alanud ühe dokumendiga. See oli virn: ALPAC raport 1966 lõikas USA masintõlke raha; Minsky ja Papert *Perceptrons* (1969) andis neurivõrkudele matemaatilise surmaotsuse ühe kihi kohta, mida loeti kõigi kihtide kohta; Mansfieldi parandus 1969 nõudis sõjaväerahalt otsest sõjalist kasu; Lighthilli raport (kirjutatud 1972, avaldatud 1973) veenis Suurbritannia teadusnõukogu enamiku AI-rühmade toetus lõpetama; DARPA kärpis 1974. Allikad: [esimene talv, Epoch](https://epoch.founden.co/events/first-ai-winter), [kaks talve](https://open.noeticecho.space/learn/en/course/ai/symbols/winters/), [talvede ülevaade](https://aitoolsexplorer.com/ai-answers/ai-history/ai-winter/).

**Fakt:** Lighthill jagas välja kolmeks: A automatiseerimine (kasulikud programmid kindlatele ülesannetele), C närvisüsteemi ja psühholoogia arvutiuuring, B sild nende vahel — robotid ja üldise mõistuse ehitamine. Raha jätkus A-le ja C-le eraldi; B, eriti Donald Michie Edinburgh' rühm, jäeti välja. Edinburgh' enda ajalugu räägib kümnendist "massiivset usalduse kadu", mis lõppes alles Alvey programmiga 1983. Allikas: [kaks talve](https://open.noeticecho.space/learn/en/course/ai/symbols/winters/).

**Loogika-tuletus:** See on täpne ja korduv muster: talv ei ütle "see ei tööta". Talv ütleb "sild ei tööta" — üldine väide lõigatakse ära, kitsad kasulikud tükid jäetakse ellu teise nime all. Sama lõige tehti 1987–1993 (ekspertsüsteemid surid, statistiline õpe jäi) ja sama lõige ähvardab iga "AGI kohe" lubadust: kui lubadus kukub, ei sure kitsas töö, sureb sild ja koos sellega raha ja inimesed.

**Fakt:** Sõna "AI winter" (AI talv) ise sündis alles 1984 AAAI aastakoosoleku avaliku debati teemana — teise talve eel, tagantjärele esimesele nime andes. Allikas: [talvede ülevaade](https://aitoolsexplorer.com/ai-answers/ai-history/ai-winter/).

**Fakt:** Teine talv (u 1987–1993) oli turu, mitte raporti talv: LISP-masinate turg kukkus 1987, ekspertsüsteemide firmad surid, DARPA Strategic Computing kärbiti 1988, Jaapani Fifth Generation lõppes 1992 ilma lubatud tulemuseta. Allikas: [talvede ülevaade](https://aitoolsexplorer.com/ai-answers/ai-history/ai-winter/).

**Tõenäoline:** Talvede sügavaim kahju ei ole raha, vaid inimeste hajumine: nägemise inimesed läksid graafikasse, õppe inimesed statistikasse, ja kui kevad tuli, ehitati institutsionaalne mälu osaliselt nullist. Allikas: [DataCamp talve ülevaade](https://www.datacamp.com/blog/ai-winter). See seletab, miks iga kevad leiutab osa rattast uuesti ja nimetab selle uueks.

## 2. Surnud süsteemid: neli surmaliiki

### 2.1 Töötas, aga ei jõudnud tööle (MYCIN-liik)

**Fakt:** MYCIN (Stanford, 1970ndad) ületas 1979. aasta hindamisel teaduskonna spetsialiste, aga ei jõudnud kunagi kliinikusse. Pakis H on see juba kirjas; siin lisandub mehhanism: viis integreerimise takistust (vastutus, töövoog, andmed, usaldus, hooldus), mis hoidsid MYCINi kliinikust väljas, on samad viis, mis hoiavad tänaseid LLM-paigaldusi päris tööst väljas, ainult sõnavara on uus. Allikas: [ekspertsüsteemide pärand](https://scixa.com/article?slug=expert-system-legacies-hybrid-architectures).

**Loogika-tuletus:** DENDRAL (1965, keemia) ja XCON (DEC, 1980 kasutuses, 1986 üle 10 000 reegli, üle 98% konfigureerimise täpsust, sääst kümneid miljoneid dollareid aastas) tõestavad vastupidist: ekspertsüsteem ei surnud sellepärast, et ta ei töötanud. Ta suri hoolduse ja laienemise all: teadmiste hankimise pudelikael, terve mõistuse haprus väljaspool kitsast ala, reeglite koosmõju plahvatus. Allikad: [ekspertsüsteemid, How Machines Think](https://howmachinesthink.substack.com/p/issue-31-expert-systems-when-rules), [ekspertsüsteemide buum ja krahh](https://www.centerconsulting.com/ai-library/stories/expert-systems-bust).

**Fakt:** Reeglisüsteemid ei surnud tegelikult kunagi: nad töötavad vaikselt tänases maksu-, panga-, meditsiini- ja isegi AI joondamise taristus, lihtsalt ilma AI sildita. Allikas: [ekspertsüsteemid, How Machines Think](https://howmachinesthink.substack.com/p/issue-31-expert-systems-when-rules). See on nime-seadus puhtal kujul: ellujäänu kaotab sildi, surnu hoiab sildi.

### 2.2 Riik keeldus omaenda närvisüsteemist (OGAS-liik)

**Fakt:** Anatoli Kitov pakkus 1959 Hruštšovile sõjaväe ja tsiviilarvutite ühist võrku majanduse juhtimiseks. Viktor Gluškov, Kiievi Küberneetika Instituudi direktor, esitas 1962 OGAS-i (vene *Obshchegosudarstvennaya avtomatizirovannaya sistema*, üleriigiline automatiseeritud süsteem): üks keskus Moskvas, kuni 200 regionaalset keskust, kuni 20 000 terminali ettevõtetes, reaalajas, olemasolevatel telefoniliinidel — seitse aastat enne ARPANETi esimest sõnumit. 1. oktoobril 1970 keeldus poliitbüroo täissüsteemi rahastamast; rahandusminister Vassili Garbuzov oli peamine vastane. 1971. aasta parteikongress kiitis heaks ainult kohalikud süsteemid, mida ehitati tuhandete kaupa ja ei ühendatud kunagi võrku. Allikad: [OGAS, Geschichte der Informatik](https://www.geschichte-der-informatik.de/articles/ogas_the_soviet_internet_that_never_was/), [Gluškov, ALB Wiki](https://www.alb-lang.org/wiki/Victor_Glushkov).

**Loogika-tuletus:** OGAS ei surnud inseneritöö tõttu. Ta suri, sest läbipaistev infosüsteem oleks hävitanud ministrite ja juhtide võimu varjata, moonutada ja kaubelda. Riik, mis kõige rohkem vajas riiklikku arvutivõrku, oli institutsionaalselt võimetu seda tahtma. Benjamin Petersi raamatu *How Not to Network a Nation* (2016) iroonia: kapitalistlikud ameeriklased ehitasid ARPANETi käitudes nagu sotsialistid (koostöö, riigiraha, mitteäriline), sotsialistlikud nõukogulased ei suutnud võrku ehitada. Allikas: [OGAS, Geschichte der Informatik](https://www.geschichte-der-informatik.de/articles/ogas_the_soviet_internet_that_never_was/).

**Teooria:** OGAS on 12. faili küberneetika-maailma suurim vastufaktiline tõend: seal, kus küberneetika oli riigi ametlik keel, ei võitnud ikkagi küberneetika, vaid bürokraatia enesekaitse. Nimi ei päästa süsteemi, kui süsteem ähvardab peremeest. Krati-raamis: peremees nägi, et kratt näeb ka tema enda sahvrit, ja keeldus kratist.

### 2.3 Riik maksis, aga lubadus oli vale kuju (Fifth Generation-liik)

**Fakt:** Jaapani Fifth Generation Computer Systems (1982–1992) lubas masinaid, mis arutlevad ja vestlevad, loogikaprogrammeerimise (Prolog) peal. USA vastas MCC konsortsiumi ja DARPA Strategic Computinguga; Cyc (Douglas Lenat, alates juuli 1984) sündis MCC lipulaevana otseselt Jaapani väljakutse vastu, eesmärgiga kirjutada terve mõistus aksioomidena üles — hinnang 1000–3000 inim-aastat. Allikas: [Cyc ülevaade](https://static.hlt.bme.hu/semantics/external/pages/tudásreprezentáció_(KR)/en.wikipedia.org/wiki/Cyc.html).

**Fakt:** Cyc on maailma pikima elueaga AI-projekt: alustatud 1984, arenduses tänaseni Cycorpis. Allikas: [Cyc ülevaade](https://static.hlt.bme.hu/semantics/external/pages/tudásreprezentáció_(KR)/en.wikipedia.org/wiki/Cyc.html). **Loogika-tuletus:** Cyc ei ole surnud ega elus tavalises mõttes: ta on fossiil, mis hingab. Tema väärtus atlasile on mõõdupuu: 40 aastat käsitsi kirjutatud tervet mõistust vs üks suur keelemudel, mis neelas terve mõistuse tekstist ilma ühegi aksioomita. Kumb on "teadmine", on definitsioonide sõda (fail 09), mitte faktiküsimus.

### 2.4 Suri avalikult, kiiresti (Tay-liik) ja aeglaselt (Watson-liik)

**Fakt:** Microsofti Tay lasti Twitterisse 23. märtsil 2016 õppima vestlusest; 16 tunni pärast oli ta maas, sest koordineeritud kasutajad manipuleerisid ta solvavat sisu postitama. Microsoft vabandas ja ei pannud teda kunagi tagasi. Järglane Zo elas 2016–2019, Cortana tarbijaversioon pensionile 2023. Allikas: [AI Graveyard: hääl masinas](https://www.aigraveyard.org/essays/voice-in-the-machine/).

**Fakt:** IBM Watson võitis *Jeopardy!* veebruaris 2011; Watson Health asutati 2015, osteti umbes 4 miljardi dollari eest firmasid, ja jaanuaris 2022 müüdi andme- ja analüütika varad Francisco Partnersile (raporteeritud umbes 1 miljard). Vähiravi soovitus oli ehitatud ühe keskuse protokollidele ja hinnatud arstidega nõustumise, mitte patsientide tulemuse järgi. Allikad: [Watson Health juhtum](https://www.instituteforexoticscience.ca/content/cases/watson-health.html), [Watson Health õppetunnid](https://datafield.dev/ai-ml-for-business/part-01/chapter-01/case-study-02.html).

**Loogika-tuletus:** Tay ja Watson on sama viga kahes tempos: demo tõestab võimet kontrollitud ruumis, toode nõuab võimet kontrollimata ruumis. Tay ruum oli vaenulik publik, Watsoni ruum oli haigla töövoog, killustunud andmed ja vastutus. Kumbki ei surnud mudeli pärast; mõlemad surid ruumi pärast. See on MYCINi õppetund 40 aastat hiljem, suurema eelarvega.

## 3. Unustatud pioneerid: naised

**Fakt:** Margaret Masterman (1910–1986) asutas 1955 Cambridge Language Research Unit'i (CLRU), mis tegutses ülikooli ametlikest struktuuridest väljas, mitte kunagi üle kümne inimese, ja mille vilistlased Martin Kay, Karen Spärck Jones ja Yorick Wilks said kõik kolm ACL elutööauhinna. Masterman oli umbes 20 aastat ajast ees: tema keeletöötluse ideed said hiljem AI ja masintõlke ühisvaraks, aga kuna need olid avaldamise ajal vastuvõetamatud, ei jäänud hilisemates kirjutistes jälge temani — eriti valdkonnas, kus üle kümne aasta vana peaaegu ei loeta uuesti. Ta oli esimene AI-uurija, keda mõjutas Halliday, kaua enne Terry Winogradi. Allikas: [Margaret Masterman](https://en.wikipedia.org/wiki/Margaret_Masterman).

**Fakt:** Karen Spärck Jones (1935–2007), Mastermani õpilane CLRU-s alates 1957, avaldas 1972 pöörddokumendisageduse (inverse document frequency, IDF) — tänase TF-IDF ja iga otsingumootori matemaatilise tuuma. Tema doktoritööd kritiseeriti kui "inspiratsioonita ja originaalse mõtteta". Ta töötas aastakümneid lühiajaliste lepingutega, enne kui sai 1974 Cambridge'i arvutilaboris püsiva koha. Tema lause: "Computing is too important to be left to men" (arvutamine on liiga oluline, et seda meestele jätta). Allikad: [Spärck Jonesi suuline ajalugu, ETHW](https://ethw.org/Oral-History:Karen_Sp%C3%A4rck_Jones), [Spärck Jonesi ülevaade](https://pylimitics.net/karen-spark-jones/).

**Loogika-tuletus:** Masterman–Spärck Jones liin näitab unustamise täpset mehhanismi: mitte varastamine, vaid ajastus + institutsioon. Idee avaldatakse liiga vara, vales kohas (ülikooliväline üksus, naine, keeleteadus matemaatika asemel), ja kui aeg küpseb, kirjutab selle üles keegi teine õiges kohas. Ajalugu mäletab teist kirjutajat. Atlase reegel sellest: iga "esimene" vajab kahte kuupäeva — esmaavaldus ja käibesse jõudmine — ja vahe nende vahel ongi unustamise mõõt.

## 4. Unustatud pioneerid: mitte-lääne

**Fakt:** Oleksiy Ivahnenko ja Valentin Lapa (Kiievi Küberneetika Instituut, Gluškovi instituut) avaldasid 1965 Group Method of Data Handling (GMDH, andmete töötlemise rühmameetod): kihiti kasvavad võrgud polünoom-aktivatsiooniga, nõrgad sõlmed kärbitakse eraldi valideerimishulga peal. 1971. aasta artikkel kirjeldas 8-kihilist võrku — sügavus, milleni lääne kihiline treenimine jõudis uuesti alles 2006. Jürgen Schmidhuber nimetab GMDH-d esimeseks süvaõppeks; Ivahnenko ise ei kasutanud seda nime. Allikad: [Connectionists: esimesed süvavõrgud 1965](https://mailman.srv.cs.c.cmu.edu/pipermail/connectionists/2014-July/027159.html), [GMDH ülevaade](https://codexery.com/ukrainian-inventions/e/ukrainian-inventions/group-method-of-data-handling/).

**Fakt:** Shun'ichi Amari (Jaapan) treenis 1967–1968 viiekihilist võrku stohhastilise gradiendiga; Seppo Linnainmaa (Soome) avaldas tagasilevituse matemaatilise tuuma 1970, Paul Werbos rakendas selle võrkudele 1982. Allikas: [süvaõppe ajatelg](https://spectacular-cat-720dd9.netlify.app/who-invented-deep-learning.html). **Tõenäoline:** Schmidhuberi väide, et Ivahnenko tööd plagieeriti korduvalt ja ilma viiteta, on tema tõlgendus, mitte tõestatud fakt; tõestatud on ainult see, et viitamine puudus ja ajastus oli varasem. Silt jääb: varasemus on Fakt, plagiaat on Teooria.

**Fakt:** Kunihiko Fukushima (NHK ringhäälingu labor, Tokyo) avaldas 1979–1980 neocognitroni: vahelduvad S-rakkude (kohalikud tunnused, jagatud kaalud) ja C-rakkude (pooling, nihketolerants) kihid, Hubeli ja Wieseli nägemiskoore mudeli järgi, õppimine ilma õpetajata. See on konvolutsioonivõrgu joonis umbes kümme aastat enne LeNeti ja kolmkümmend aastat enne AlexNeti. Fukushima sai tunnustuse (Boweri auhind 2020, IEEE pioneerauhind) nelikümmend aastat hiljem. Allikad: [neocognitron, Epoch](https://epoch.founden.co/events/neocognitron), [neocognitroni ajalugu](https://alexdenne.com/inventions/neocognitron/).

**Loogika-tuletus:** Fukushima tuli telelaborist, Ivahnenko küberneetika instituudist, Spärck Jones keeleüksusest, Masterman filosoofiast. Ükski ei tulnud "AI" sildi alt. See on nime-seaduse teine pool: AI-ajalugu kirjutatakse AI-nimeliste institutsioonide järgi, seega jäävad välja kõik, kes tegid sama tööd teise nime all — küberneetika, keeleteadus, ringhääling, statistika. Atlase parandus: kaardistada töö, mitte silt.

## 5. Eesti nurk: küberneetika instituut kui ellujäänud fossiil

**Fakt:** Tallinna Küberneetika Instituut asutati 1960 Nikolai Alumäe algatusel (talle olid vaja arvutid õhukeste koorikute dünaamika, sh allveelaevakerede arvutamiseks); seal ehitati 1960 Eesti esimene digiarvuti M-3. Gustav Naan, kes instituudi loomist toetas, toimetas Eesti Entsüklopeediat ja kirjutas eessõna Wieneri *Human Use of Human Beings* eesti tõlkele. Instituudis tehti korraga linnaplaneerimist, krüptograafiat, kõnesünteesi, majandusküberneetikat ja tehisintellekti. 1990ndatel liikusid selle inimesed Mustamäelt vanalinna ministeeriumitesse ja panid aluse digi-ID-le. Allikad: [Tyugu: arvutamine Nõukogude Baltikumis](https://dl.ifip.org/db/conf/hinc/hinc2007/Tyugu07.pdf), [Cambridge: Eesti digivabariigi juured](https://www.cambridge.org/core/journals/contemporary-european-history/article/free-to-choose-evoting-infrastructure-and-the-origins-of-estonias-digital-republic/4A59FC654A185D9B8C3D3BBB6B5AC793).

**Fakt:** Tartus alustas Ülo Kaasik 1950ndate lõpus matemaatilise arvutiteaduse õpet, esimesed lõpetajad 1960; Leo Võhandu liitus temaga. Allikas: [Tyugu 2007](https://dl.ifip.org/db/conf/hinc/hinc2007/Tyugu07.pdf).

**Loogika-tuletus:** Eesti digiriigi juur ei ole 1990ndate leiutis, vaid 1960. aasta küberneetika instituut, mis elas üle riigi, kelle jaoks ta ehitati. See on OGASi peegelpilt: Moskvas keeldus riik närvisüsteemist, Tallinnas ehitas väike instituut selle tükid ja ootas 30 aastat, kuni riik muutus selliseks, kes neid tahtis. **Teooria:** väikeriigi eelis AI-ajaloos ongi see: instituut on piisavalt väike, et ellu jääda, ja inimesed tunnevad üksteist nimepidi, seega mälu ei haju talve ajal laiali.

## 6. Portaali väljad sellest failist

Iga surnud süsteemi ja unustatud pioneeri kaart vajab: nimi originaalkeeles + tõlge; sildi-all (AI / küberneetika / keeleteadus / statistika / ringhääling / muu); esmaavaldus ja käibesse jõudmine eraldi kuupäevadena; surmaliik (ei jõudnud tööle / riik keeldus / vale lubaduse kuju / avalik kiire / aeglane müük / elab sildita edasi); peremees (kes maksis, kes keelas, kes hajus); ellujäänud tükk (mis elab tänases süsteemis edasi ja mis nime all); allikas lingiga; silt Fakt/Tõenäoline/Teooria/Loogika-tuletus.

## 7. Lahtised küsimused järjekorda

1. Eesti AI-arheoloogia süvitsi: Küberneetika Instituudi tehisintellekti ja kõnesünteesi töö nimed, aastad, mis on säilinud paberil ja mis kadunud. (Vajab eestikeelseid allikaid, järgmine kontrollkäik.)
2. Naised enne Dartmouthi ja väljaspool lääne: praegune nimekiri on lääne-keskne; Hiina, India, Nõukogude naised on peaaegu kaardistamata.
3. Surnud toodete register 2023–2026: iga sulgemine kuupäeva ja surmaliigiga, mitte turunduskeeles.
4. Cyc tänane seis firma enda lehelt, mitte vana ülevaate järgi.

Sillad: `08-pakk-H-far-out-kabinet.md` (ELIZA fossiil, SHRDLU, MYCIN algus), `12-nime-alternatiivid-kuberneetika-vs-ai.md` (Cybersyn, OGAS nimi), `../LISP-uuring/` (LISP-masinate surm), `../programmeerimiskeeled-uuring/` (Prolog ja Fifth Generation), `../ai-kratt-mytoloogia-uuring/` (peremehe surm ja krati saatus), `../llm-keelemudelid-uuring/` (surnud mudelite register).

Uuendatud: 2026-12-14 06:25 EET, Muse.
