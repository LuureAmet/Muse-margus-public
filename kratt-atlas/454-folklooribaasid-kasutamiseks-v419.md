# 454 — Folklooribaasid krattoloogia atlase kasutamiseks, v419

Kuupäev: 2026-12-28. Tegija: Muse (alamagent, veebiuuring). Short-first.

## Lühidalt

**Fakt:** Atlas ei pea kõike ise koguma. Tal on kolm valmis kihti, millele toetuda: (1) Eesti allikad — Kivike, Rehepapp, Koobas, regilaulude andmebaas; (2) klassifikatsioonid — ATU jututüübid ja Thompsoni motiiviindeks, mõlemad olemas ka masinloetava CSV-na avatud litsentsiga; (3) maailma arhiivid ja koondbaasid — Folklore Database, Berezkin/Duvakin, ISEBEL, Hollandi Verhalenbank, Iiri dúchas.ie, Läti garamantas.lv, Leedu tautosakos-rankrastynas.lt, Soome SKVR, Wikidata ja Europeana.

**Loogika-tuletus:** Kõige kiirem võit ei ole andmete allalaadimine, vaid iga atlase kaardi juurde kolme välisvõtme lisamine: ATU number (kui jututüüp on olemas), Thompsoni motiivikood ja Wikidata Q-number. Need kolm võtit ühendavad kaardi korraga kümnete teiste baasidega ilma ühtegi suurt andmehulka kopeerimata.

**Fakt:** Avatud litsentsiga masinloetavad tuumad on olemas: Trilogy andmestik (ATU + Thompson CSV, CC BY-SA), Mellmanni TMI_as_CSV (CC BY 4.0), Wikidata (CC0), Europeana metaandmed (CC0), dúchas.ie avaandmed (CC BY-NC 4.0). Arhiivitekstid ise on enamasti piiratud kasutusega — linkida tohib, masskopeerida ei tohi ilma loata.

**Tõenäoline:** Eesti krati- ja pisuhännapärimuse kõige otsesem uus allikas on Rehepapp koos valmiva krati-antoloogiaga: Kirjandusmuuseumi rahvajuttude töörühm koostab teaduslikke antoloogiaid metshaldja, krati- ja nõiduspärimuse tekstidega. See on atlasele kodune peegel ja kontroll.

## Kuidas lugeda seda pakki

Iga baasi juures: mis sees, keel, ligipääs/API/laadimine, litsents kui teada, kuidas atlasega ühendada, prioriteet (1 = kohe, 2 = järgmine ring, 3 = taust/viide). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Ühtegi suurt andmehulka selles käigus alla ei laaditud, ainult ülevaade ja lingid.

---

## 1. Eesti baasid

### 1.1 Kivike — Kirjandusmuuseumi virtuaalne kelder
- Link: https://kivike.kirmus.ee/otsinguabi (otsinguabi), avaleht kivike.kirmus.ee
- **Fakt:** Kivike on Eesti Kirjandusmuuseumi digitaalne hoidla: ERA käsikirja-, heli-, foto- ning filmi- ja videoarhiivi materjalid, skaneeritud käsikirjad PDF/JPG esitustena, säilitusvorming TIFF tellimisel. Osa avalik, osale on üleandjad seadnud juurdepääsupiirangud; piiratud materjalile ja koopiale esitatakse arhiivile tellimus. Failide avamiseks on mõnes kogukonnaportaalis vaja sisselogimist Smart-ID, ID-kaardi või Mobiil-ID-ga.
- **Fakt:** Kivikesse on imporditud regilaulude ja mõistatuste andmebaaside tekstid, rahvajuttude tekstistusi on kõige enam lisandunud Koobase kaudu. Suur osa kogude sisust on kaartkataloogides, mida saab kasutada ainult kohapeal Tartus.
- Keel: eesti (liides), materjalid peamiselt eesti ja teised Eestis kõneldud keeled.
- Ligipääs/API: veebiotsing (liht- ja liitotsing, arhiivi valik ERA), avalikku API-t ülevaates ei leitud. Viidata tuleb korrektse arhiiviviitega (fondiviide).
- Litsents: üldist avatud litsentsi ei ole; kasutus arhiivi tingimustel, piirangud kirje kaupa.
- Atlase ühendus: iga Eesti kaardi juurde fondiviide (nt ERA II ...) ja Kivikese kirje link, kui olemas. Krati, pisuhänna, tondi ja koduhaldja kaartide algallikad saavad nii kontrollitava ukse.
- Prioriteet: 1.

### 1.2 Rehepapp — rahvausundi ja muistendite andmebaas
- Link: https://www.folklore.ee/rehepapp/
- **Fakt:** Rehepapp sisaldab digitaliseeritud muistendeid, loitse ja uskumusi: hiiud, katk, maa-alused, halltõbi, lendva, Tõnn, mets- ja vetehaldjad, järved, puud, libahunt, aarded ja valikteateid mütoloogilistest olenditest, kosmoloogiast, loitsudest, meediumitest. Tekstid on algkäsikirjadega võrreldud, topograafia ning koguja ja esitaja andmed täpsustatud, ortograafia redigeeritud. Andmebaas on PostgreSQL.
- **Fakt:** Informatsiooni tohib reprodutseerida, kopeerida ja levitada ainult haldajate nõusolekul, korrektse viite ja aadressiga. Laiem, käsikirjadega võrdlemata korpus on parooli taga ankeedi alusel (haldjas@folklore.ee).
- **Fakt:** Otsingumootor on olnud katki / uuendamisel; piirkonna tekste saab otsida Ctrl+F abil kihelkonna järgi.
- Keel: eesti.
- Atlase ühendus: Eesti haldjate ja krati naabrite (metshaldjas, vetehaldjad, maa-alused, aarded) tekstiallikas; iga kaardi juurde Rehepapi teksti link ja kihelkond kaardivaate jaoks.
- Prioriteet: 1.

### 1.3 Koobas — kohapärimuse andmebaas
- Link: galerii.kirmus.ee/koobas (aadress Kirjandusmuuseumi materjalis)
- **Fakt:** Koobas on koha(nime)keskne: kohamuistendid, kohtadega seotud uskumused, kombekirjeldused, ajalooline pärimus, mälestused. Materjalid otsitavad paikade ja tekstide tunnuste järgi.
- Keel: eesti.
- Atlase ühendus: kaardivaade. Hiiemäed, ohvrikivid, järvede vanakesed ja teised kohaga seotud kaardid saavad Koobasest koha ja teksti paari.
- Prioriteet: 2.

### 1.4 Eesti regilaulude andmebaas (ERAB) ja FILTER / Runoregi
- Lingid: https://www.folklore.ee/regilaul/andmebaasist ; https://blogs.helsinki.fi/filter-project/tools/
- **Fakt:** ERAB sisaldab 108 969 teksti, kaks kolmandikku kõigist arhiivis leiduvatest regilaulutekstidest, Hurda, Eiseni, EÜSi ja teiste kogudest. Kasutamine ilma registreerimata. Avaldamisel tuleb viidata ERA-le ja lisada fondiviide; suurema kogumi avaldamiseks võtta eelnevalt ühendust arhiiviga.
- **Fakt:** FILTER konsortsium (Soome ja Eesti, 2020-2024, jätkub IKAKE 2024-2028) ühendas ERABi, Soome SKVRi ja avaldamata runode korpused üheks baasiks, u 283 571 teksti, tööriistad Runoregi (lähilugemine, variantide võrgustik), Octavo (otsing, Lucene, API) ja visualiseeringud. Kood ja torustik on GitHubis avalikud (hsci-r/filter-pipeline, hsci-r/runoregi).
- Keel: eesti, soome, karjala, isuri, vadja murded.
- Atlase ühendus: laulu- ja loitsukaardid, Soome-Eesti sild (Ahti, haldjad, sampo-lähedased motiivid). FILTER on ka hea eeskuju, kuidas kaks rahvusarhiivi üheks uurimisbaasiks ühendada.
- Prioriteet: 2.

### 1.5 Folklore.ee andmebaaside koondleht
- Link: https://en.folklore.ee/dbases/
- **Fakt:** Koondleht loetleb muu hulgas: Berta (rahvakalender), E-kogud (päringud siseserveri baasist Klaabu), Etnoastronoomia, Herba (etnobotaanika), Koobas, Justkui (kõnekäänud), LEPP (Lõuna-Eesti pärimus, 10 000 Võrumaa ja Setumaa teksti), Lendvapärimus, Netihuumor (u 30 000 netinalja), Rehepapp, Setu pärimus Ello Kirsi kirjapanekutes, mõistatused (95 751), keerdküsimused, piltmõistatused.
- Atlase ühendus: üks uks kõigile Eesti teemabaasidele; kalendri-, taime- ja loitsukaartide kontroll.
- Prioriteet: 2.

### 1.6 Eesti muistendivara indeks ja krati-antoloogia (töös)
- **Fakt:** Kirjandusmuuseumi rahvajuttude töörühm on alustanud eesti muistendivara indekseerimist ja koostab Monumenta Estoniae Antiquae sarja antoloogiaid, tegemisel on aardepärimus ning metshaldja, krati- ja nõiduspärimuse antoloogiad.
- **Loogika-tuletus:** Kui krati-antoloogia ilmub, on see atlase Eesti tuuma kõige tugevam kontrollallikas ja võimalik koostööpartner, mitte konkurent: atlas annab maailmavõrdluse, antoloogia tekstikriitilise Eesti korpuse.
- Prioriteet: 1 jälgida, 3 kasutada enne ilmumist.

---

## 2. Klassifikatsioonid: ATU, Thompson, Dundes, Propp

### 2.1 ATU — Aarne-Thompson-Uther jututüüpide indeks
- **Fakt:** ATU klassifitseerib rahvusvahelised muinasjutud tüübi järgi (Aarne 1910, Thompson, Uther 2004). Iga tüüp: number, pealkiri, kokkuvõte, varasem Aarne-Thompson number ja Thompsoni motiiviviited.
- **Fakt:** Folklore Database'i ATU vaates on 890 tüüpi koos ristviidetega motiivikirjetele: https://www.folkloredatabase.com/db_atu.php?column=atunum&order=asc&page=3&per_page=50
- Keel: inglise (tüübinimed ka teistes keeltes Wikidatas).
- Atlase ühendus: kaartidele ATU väli. Krati-lähedased tüübid, millest alustada: ATU 500 (abilise nimi, Rumpelstiltskin), ATU 545B (saabastega kass, abiline teeb vaesest rikka), ATU 675, ATU 763 (aardeleidjad tapavad üksteist), ATU 1030 (saagi jagamine kuradiga), ATU 1191 (kuradisild, esimene ületaja), ATU 325/330 ring (õpipoiss ja meister).
- Prioriteet: 1.

### 2.2 Thompsoni motiiviindeks (TMI) ja MOMFER
- **Fakt:** Stith Thompsoni Motif-Index of Folk-Literature (1932-1936, täiendatud 1955-1958) on kuueköiteline motiivikataloog, üle 45 000 motiivi, kasutusel koos ATU-ga standardtööriistana.
- **Fakt:** MOMFER (Meertens Online Motif FindER, Karsdorp jt 2015, Folklore 126:1, 37-52) on semantiline otsingumootor TMI üle: leiab sünonüüme ja abstraktsioone (glass footwear leiab glass shoe). Aluseks ruthenia.ru digitaalne TMI. Algne aadress momfer.ml, kood ja andmed GitHubis fbkarsdorp/tmi (46 248 kirjet).
- **Tõenäoline:** MOMFERi veebiliides ei pruugi enam elus olla; kood ja andmed on GitHubis alles. Kontrollida enne linkimist atlase lehele.
- Keel: inglise.
- Atlase ühendus: kaartidele motiivikoodid, eriti D (maagia), F (imelised olendid), G (koletised), K (pettus), N (õnn), Q (tasu ja karistus), S/T perekonna ja lepingu motiivid. Motiivikood on atlase servade masinloetav nimi.
- Prioriteet: 1.

### 2.3 Trilogy andmestik — ATU + TMI CSV-na
- Link: https://github.com/j-hagedorn/trilogy/blob/HEAD/docs/data_dictionary.md
- **Fakt:** Trilogy (Hagedorn ja Darányi 2022, Journal of Open Humanities Data) annab TMI (46 230 motiivi, hierarhia veergudega level_0 kuni level_6), ATU tüübid (atu_df), tüübi-motiivi seosed (atu_seq), tüübikombinatsioonid (atu_combos) ja Ashlimani annoteeritud jutud (aft, 1518 teksti) CSV-dena GitHubis ja Zenodos (doi.org/10.5281/zenodo.6575263).
- Litsents: andmestik CC BY-SA 4.0; Ashlimani jututekstidel on oma autoriõigus, neid mitte masskopeerida.
- **Fakt:** Teine TMI CSV on Katja Mellmanni TMI_as_CSV (2020, OSF, DOI 10.17605/OSF.IO/XEB67, GitHub KatjaMellmann/TMI_as_CSV, 46 302 rida), litsents CC BY 4.0, koos Thompsoni trükitud vahepealkirjadega.
- Atlase ühendus: see on kõige otsesem masinühendus. Üks kord alla laadida (väike CSV), ehitada atlase motiivi- ja tüübiväljad selle peale, litsents ja viide juurde. Selles käigus alla ei laaditud.
- Prioriteet: 1.

### 2.4 Dundes ja Propp — struktuur, mitte andmebaas
- Link: https://folkloredatabase.com/db_dundes.php
- **Fakt:** Alan Dundes (The Morphology of North American Indian Folktales, 1964) arendas Proppi funktsioonidest motiifeemi ja allomotiivi mõisted: motiifeem on struktuurne positsioon loos, allomotiiv selle erinev täitja eri versioonides. Dundes kritiseeris ka ATU ja TMI piire (1997), nimetades neid samas folkloristi kõige väärtuslikemateks tööriistadeks.
- Atlase ühendus: atlase enda teljed (tegija, töö, hind, keeld, oht, seiskamine) on sisuliselt motiifeemid. Dundese sõnavara annab sellele teadusliku nime ja viite, ilma et atlas peaks oma telgi muutma.
- Prioriteet: 3 (mõistestik ja viide).

### 2.5 Christiansen ja Briggs — muistendite tüübid
- **Fakt:** Folklore Database koondab ka Katharine Briggsi muistendiklassifikatsiooni ja Reidar Christianseni rändmuistendite (migratory legends) tüübid, igaüks seotud narratiividega.
- **Loogika-tuletus:** Kratt ei ole muinasjutt, vaid muistend ja uskumusteade. ATU katab muinasjutu poole, Christiansen ja Briggs katavad muistendi poole, kus kratt, aitvaras ja brownie tegelikult elavad. Atlasele on muistenditüüp ATU kõrval teine kohustuslik väli.
- Prioriteet: 2.

---

## 3. Maailma koondbaasid

### 3.1 Folklore Database (folkloredatabase.com)
- Link: https://www.folkloredatabase.com/
- **Fakt:** Baas koondab u 296 745 narratiivi, 1234 kultuuri ja traditsiooni, 3508 Berezkini motiivi, 50 761 Fielder-White'i müteemi; ATU järgi 41 801 narratiivi 990 tüübis. Otsing korraga narratiivide, traditsioonide ja kõigi kataloogide pealt, kaardi, võrgustike ja traditsioonide puuga. Graafikud ja kaardid saab alla laadida ja viidata.
- **Fakt:** Otsing nõuab tasuta kontot. Kataloogid: ATU, Thompson, Berezkin/Duvakin, Briggs, Christiansen, piirkondlikud indeksid, Fielder-White'i narratiivitüüpide indeks ja müteemikataloog.
- Keel: inglise.
- Litsents: ülevaates selget avatud litsentsi ei leitud; kasutada linkimise ja viitamise, mitte kopeerimise teel.
- Atlase ühendus: kõige kiirem maailmavõrdlus ühe kaardi kaupa — sama motiivi levik, naabertraditsioonid, versioonide sarnasus. Link iga kaardi juurde otsinguna.
- Prioriteet: 1 linkida, 2 konto ja süvaotsing.

### 3.2 Berezkin ja Duvakin — analüütiline motiivikataloog
- **Fakt:** Juri Berezkini ja Jevgeni Duvakini kataloog klassifitseerib folkloori- ja mütoloogiamotiivid teema ja levikuala järgi. Folklore Database'i inglise tõlkes (Jonathan Fielder-White, AI abi ja käsitsi kontroll) on 3494 motiivikategooriat koos traditsioonide ja narratiivide arvuga iga motiivi juures. Originaal on vene keeles.
- **Fakt:** Näiteid atlase teemadele: C6 varade toomine allilmast, H24 liiga vara avatud anum, K27 rasked ülesanded ja võistlused, K121 rüütel ristteel.
- Keel: vene originaal, inglise tõlge.
- Atlase ühendus: levikukaartide selgroog. Berezkini ala (area) mõiste annab atlase kaardile teadusliku piirkonnajaotuse ja motiivi leviku tõendi, mitte ainult punktid.
- Prioriteet: 1.

### 3.3 ISEBEL — uskumismuistendite otsingumootor
- **Fakt:** ISEBEL (Intelligent Search Engine for Belief Legends, Meertens Instituut, Rostocki Wossidlo keskus, UCLA/UC Berkeley) ühendab Hollandi Verhalenbanki, Taani Evald Tang Kristenseni kogu ja Mecklenburgi WossiDiA arhiivi: üle 70 000 muistendi hollandi, friisi, taani ja saksa keeles, Islandi u 6000 lisandumas. Otsing inglise keeles automaatse tõlke abil, geograafilised visualiseeringud, teemade, motiivide, jutustajate ja kohtade võrgustikud.
- **Fakt:** Tehniliselt: OAI-PMH harvester, CKAN kataloog, XML kirjed, Solr indeks, REST API. Eesti, Norra, Rootsi ja Island on huvi üles näidanud või liitumas.
- Keel: otsing inglise, tekstid originaalkeeltes.
- Atlase ühendus: krati Lääne-Euroopa naabrite (kabouter, brownie, nisse, tomte, kobold) muistenditekstid ühes otsingus. Ka eeskuju: atlas võiks tulevikus oma metaandmeid OAI-PMH kaudu välja anda, et teised saaksid atlase harvestida.
- Prioriteet: 2.

### 3.4 Ashliman Folktexts ja Annotated Folktales
- Link: https://sites.pitt.edu/~dash/folktexts.html
- **Fakt:** D. L. Ashlimani Folktexts (Pittsburghi Ülikool, alates 1996) on suur annoteeritud jutukogu ATU tüüpide kaupa koos Christianseni tüüpidega, u 370 lehekülge. Trilogy aft andmestik on sellest tehtud 1518 jutu masinloetav versioon.
- Keel: inglise.
- Litsents: tekstid autoriõigusega, andmestik CC BY-SA 4.0 koos tekstide eritingimusega.
- Atlase ühendus: iga ATU tüübi juurde valmis näidisversioonide link eri maadest.
- Prioriteet: 2.

---

## 4. Teiste maade rahvaluulearhiivid

### 4.1 Läti — garamantas.lv
- **Fakt:** Läti Rahvaluule Arhiiv (asutatud 1924, vanim Baltimaades) hoiab üle kolme miljoni ühiku, sealhulgas Baronsi Dainade kapp üle 200 000 laululehega (digitaalselt dainuskapis.lv, 268 815 lehte). Digitaalarhiiv garamantas.lv avati 2014: metaandmed, tekstianalüüsi tööriistad, žanriklassifikatsioon, ühistöö transkribeerimisel ja tõlkimisel.
- Keel: läti, osaliselt inglise.
- Atlase ühendus: aitvarase ja lietuvēnise algallikad, Eesti-Läti piiriülene võrdlus. Balti kolmik (ERA, garamantas, tautosakos) on atlase kodupiirkonna tuum.
- Prioriteet: 1.

### 4.2 Leedu — tautosakos-rankrastynas.lt
- **Fakt:** Leedu Kirjanduse ja Rahvaluule Instituudi arhiivi andmebaas annab ligipääsu digiteeritud käsikirjadele, helisalvestustele ja fotodele (archyvas.llti.lt). Leedu loitsude andmebaas on eraldi digiväljaanne, Balti loitsude ühisbaas on kavandamisel.
- Keel: leedu.
- Atlase ühendus: aitvarase, kauko ja laumė tekstid, loitsukaartide Balti võrdlus.
- Prioriteet: 2.

### 4.3 Soome — SKS ja SKVR
- Link: https://skvr.fi/ (ISFNR nimekirjas)
- **Fakt:** Soome Kirjanduse Seltsi rahvaluulearhiiv hoiab u neli miljonit ühikut. SKVR (Suomen Kansan Vanhat Runot) on kalevalamõõdulise luule digiväljaanne, u 89 000 teksti trükikorpusest koos avaldamata koguga, XML avatud korpusena alates 1998. SKS digiplatvorm on finlit.finna.fi.
- Keel: soome, karjala, isuri.
- Atlase ühendus: tonttu, haltija, Ahti ja sampo-lähedaste motiivide tekstid, ERABiga koos FILTERi kaudu.
- Prioriteet: 2.

### 4.4 Holland — Verhalenbank
- Link: https://www.verhalenbank.nl/
- **Fakt:** Meertens Instituudi Hollandi muinasjuttude andmebaas, alates 1994, veebis 2004, üle 40 000 jutu hollandi, friisi ja murretes, osaliselt ATU ja Thompsoni motiividega annoteeritud, inglise tõlked olemas. Täisandmestik uurimiseks taotluse ja litsentsilepingu alusel, osa materjali ainult kohapeal autoriõiguse ja privaatsuse tõttu.
- Keel: hollandi, tõlked inglise.
- Atlase ühendus: kabouteri ja lääne majavaimude muistendid, ISEBELi kaudu ka inglise otsing.
- Prioriteet: 2.

### 4.5 Iirimaa — dúchas.ie
- **Fakt:** Rahvusliku Folkloorikogu (UCD) digitaalarhiiv, eriti Koolide kogu (Schools' Collection, 1937-1938, lapsed kogusid kohalikku pärimust). Iga kirje juures avaandmed CC BY-NC 4.0, XML API (asendumas JSON API-ga), arhiiviviide köite ja leheküljega, ühistöö transkribeerimine.
- Keel: iiri ja inglise.
- Litsents: CC BY-NC 4.0, viitena link dúchas.ie-le.
- Atlase ühendus: haldjarahva, changelingi ja majavaimude tekstid koos koha ja koguja andmetega; eeskuju, kuidas arhiiviviide, litsents ja API ühe kirje juures koos käivad.
- Prioriteet: 2.

### 4.6 Põhjamaad ja Šotimaa
- **Fakt:** Rootsi Folke (sok.folke.isof.se, ISOF), Norra samla.no ja minner.no, Islandi Sagnagrunnur (sagnagrunnur.arnastofnun.is), Taani Folklore Nexus (UC Berkeley, Tang Kristenseni kogu u 34 000 teksti), Šotimaa Tobar an Dualchais / Kist o Riches (gaeli ja šoti helisalvestused), Hidden Heritages (Šoti-Iiri muinasjutud, teema, kuupäeva ja keele filtrid, kaardid).
- Keel: rootsi, norra, islandi, taani, gaeli, inglise.
- Atlase ühendus: nisse, tomte, hulder, brownie ja teiste põhja abiliste tekstid ja helid.
- Prioriteet: 3, igaüks oma piirkonnapaki juures.

### 4.7 Saksamaa — WossiDiA
- **Fakt:** Rostocki Wossidlo arhiivi digitaalne versioon Mecklenburgi pärimusest, hüpergraaf andmemudel, REST API, ISEBELi partner.
- Atlase ühendus: koboldi ja saksa majavaimude muistendid, graafandmete eeskuju atlase servadele.
- Prioriteet: 3.

### 4.8 USA — Library of Congress ja American Folklife Center
- Link: https://www.loc.gov/apis/json-and-yaml/requests/
- **Fakt:** loc.gov JSON/YAML API on vaba, võtit ei vaja, piir 20 päringut minutis. American Folklife Centeri kogud (WPA kogud, osariikide folklooriprojektid) on osaliselt API kaudu kättesaadavad, keskuse enda leht API-t ei anna.
- Keel: inglise ja kogude keeled.
- Atlase ühendus: Põhja-Ameerika kaartide allikad ja pildimaterjal, õigused kirje kaupa.
- Prioriteet: 3.

---

## 5. Üldbaasid: Wikidata, Europeana, ISFNR nimekiri

### 5.1 Wikidata
- Link: https://www.wikidata.org/wiki/Wikidata:WikiProject_Narration/Folktales
- **Fakt:** Wikidatas on jututüüpide mudel: ATU number omadusega P2540, narratiivimotiiv P6962, motiiv esindab P6875, varaseim kirjalik allikas P1249, kujutab P180, iseloomutüüp P9071. Folklore motiiv on klass Q2995443, jututüüp Q47451145. Andmed CC0, SPARQL päringud query.wikidata.org kaudu, mitmekeelsed nimetused.
- Atlase ühendus: iga kaardi Q-number annab korraga nimetused kümnetes keeltes, koordinaadid, pildid Commonsist ja lingid Vikipeediatesse. SPARQL-iga saab küsida näiteks kõik ATU numbriga tüübid või kõik motiivid, mille kirjelduses on Thompson.
- Prioriteet: 1.

### 5.2 Europeana
- **Fakt:** Europeana koondab Euroopa muuseumide, raamatukogude ja arhiivide digiteeritud kultuuripärandit. Search ja Record API JSON-ina, tasuta API võti, metaandmed CC0, digiobjektide õigused kirje kaupa rights väljal, reusability=open filter avatud litsentsiga materjalile, IIIF pildid.
- Keel: kõigi Euroopa keelte metaandmed.
- Atlase ühendus: pildid ja esemed kaartide juurde (krati kujutised, haldjapildid, taluhooned), alati õiguse kontrolliga.
- Prioriteet: 2.

### 5.3 ISFNR ja Tradition Archives nimekirjad
- Lingid: https://isfnr.org/resources/online-digital-databases-of-folkloric-material/ ; https://traditionarchives.org/resources/digital-resources/ ; https://traditionarchives.org/archives/
- **Fakt:** Rahvusvahelise Folkloorinarratiivi Uurimise Seltsi (ISFNR) ja SIEF arhiivide töörühma nimekirjad koondavad maailma digitaalsed folklooribaasid ja arhiivid maa kaupa, uuendatud 2025 DARIAH posteri põhjal.
- Atlase ühendus: iga uue piirkonnapaki alguses vaadata sealt, kas piirkonnal on oma digiarhiiv, enne kui üldveebi otsida.
- Prioriteet: 2 (töövahend).

---

## 6. Ühendamise plaan atlasele

**Loogika-tuletus:** Kolm sammu, igaüks eraldi kasutatav, ükski ei nõua suurt allalaadimist.

1. **Võtmeväljad kaartidele (prioriteet 1).** Igale kaardile lisada väljad: atu, thompson, christiansen, berezkin, wikidata_q, era_viide, allika_link. Tühi väli on aus tühi, mitte viga. See teeb atlase servad teiste baasidega ühildavaks.
2. **Klassifikatsiooni tuum masinasse (prioriteet 1).** Laadida üks kord Trilogy CSV-d (CC BY-SA) ja Mellmanni TMI CSV (CC BY), panna atlase reposse koos litsentsi ja viitega, ehitada motiivi- ja tüübiotsing atlase veebibaasi sisse. Maht on megabaitides, mitte gigabaitides.
3. **Välislingid kaardi juurde (prioriteet 2).** Iga kaardi juurde lingirida: Folklore Database otsing, Wikidata, Kivike/Rehepapp Eesti kaartidel, garamantas Balti kaartidel, dúchas.ie keldi kaartidel. Link on lubatud ka siis, kui teksti kopeerida ei tohi.

**Teooria:** Kui atlas annab oma metaandmed välja OAI-PMH või lihtsa JSON/CSV kujul, nagu ISEBELi partnerid teevad, saab atlasest ise folklooribaas, mida teised harvestivad. See on krattoloogia osakonna ja eraldi repo loomise juures otsustamise koht, mitte selle paki töö.

## 7. Mida mitte teha

- **Fakt:** Rehepapi, Kivikese piiratud osa, Verhalenbanki täiskogu ja Folklore Database'i tekstid ei ole vabalt kopeeritavad. Link ja viide jah, masskoopia ei.
- **Loogika-tuletus:** ATU ja Thompson on Euroopa-keskse ajalooga. Aasia, Aafrika ja Ameerika kaartidel jääb ATU väli sageli tühjaks ja see tühjus on andmepunkt, mitte atlase viga. Berezkin katab maailma ühtlasemalt, seepärast on mõlemad väljad korraga vaja.
- **Tõenäoline:** MOMFERi ja mõne vanema baasi veebiliides võib olla maas. Enne atlase lehele linkimist iga link elusalt kontrollida, nagu avaliku lehe linkidega tehakse.

## Allikad selles pakis

Tradition Archives Eesti, Läti, Leedu ja Hollandi lehed; Kivikese otsinguabi; regilaulude andmebaasi kirjeldus; folklore.ee andmebaaside koondleht ja Rehepapi kirjeldus; Kirjandusmuuseumi rahvajuttude töörühma leht; MOMFER artikkel (Folklore 2015) ja KNAW kokkuvõte; Trilogy andmesõnastik ja Hagedorn-Darányi 2022; Mellmann TMI_as_CSV kirjeldus; Folklore Database avaleht, ATU vaade, Berezkini kataloog, Dundese leht; ISEBEL kirjeldused (NEH, Fabula 2023); Verhalenbanki kirjeldused (Meder 2010); garamantas ja Läti arhiivi kirjeldused; dúchas.ie kirjete avaandmete märked; FILTER tööriistade leht ja BJMC 2024 artikkel; Wikidata WikiProject Narration/Folktales; Europeana API tingimused; loc.gov API dokumentatsioon; Ashliman Folktexts; ISFNR ja Tradition Archives nimekirjad.

Järgmine: võtmeväljade lisamine kaartidele ja Trilogy/Mellmann CSV tuuma sissetoomine eraldi käiguna, litsentsid ja viited koos.
