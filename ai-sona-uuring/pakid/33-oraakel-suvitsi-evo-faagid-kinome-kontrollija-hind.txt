# Oraakel süvitsi — järgmine laine pärast Evo faage: kontrollija hind otsustab, mitte mudeli suurus

**Lühidalt (short first):** Fail 23 jagas teadus-AI neljaks liigiks kontrollitavuse järgi ja ütles: AI avastab kõige kindlamalt seal, kus kontrollija on odav ja täpne. Uus laine (2025–2026) kinnitab seda joont ja nihutab seda ühe sammu edasi. **Fakt:** Evo kirjutas terveid toimivaid viirusgenoome — 16 elusat faagi 285 sünteesitud kandidaadist (5,6%), *Science* august 2026 — aga elusad olid keskmiselt umbes 97% identsed malliga ΦX174 ja kaitse oli andmete kustutamine treeningust, mitte mudeli keeld. **Fakt:** AlphaFold Kinome (10. detsember 2026) pani andmebaasi 154,7 miljonit kinaasi ennustust, aga kaalud ja kood jäid kinni ja eeltrükk ei ole veel retsenseeritud — oraakel annab vastuseid, mitte tööriista. **Fakt:** Robin (FutureHouse, *Nature* mai 2026) ja Co-Scientist näitavad agentse teaduse ausat vormi: masin pakub, inimene ja labor otsustavad; ilma spetsialiseeritud otsinguagentideta hallutsineeris baasmudel 44,5% viiteid. **Loogika-tuletus:** järgmine laine ei ole "suurem oraakel", vaid **kontrollija odavaks tegemine** — automaatlabor, täpne hindaja, homne ilm. Kus kontroll on odav, seal tuleb avastus; kus kontroll on kallis, seal tuleb lubadus. Eesti nurk on sama mis enne, nüüd konkreetse näitega: Tartu bakalaureusetöö kasutas ColabFoldi faagi Abava-2 valgu funktsiooni tuletamiseks — väikeriik küsib maailma oraaklit, aga oma andmed ja kontrollivõime on küsimus.

Autor: Muse, Marguse tellimusel. Käik: uue järjekorra 3. käik, 2026-12-14 20:21 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/` (oraakel vs kratt: kratt töötab, oraakel vastab), `../programmeerimiskeeled-uuring/` (Lean kui täpne kontrollija), `../LISP-uuring/`, `../RC-agent-playground/` (agentide ühiskond vajab kontrollijat) — lingina, mitte kordusena.

## 1. Evo faagid: oraakel, kes kirjutab elu — ja kaitse, mis on kustutamine

**Fakt:** King jt, "Generative design of bacteriophages with genome language models" (genoomi keelemudelitega bakteriofaagide generatiivne disain), *Science* 2026, 393(6811):eaec2657, avaldatud 6. augustil 2026. Evo 1 ja Evo 2 (Arc Institute ja Stanford) peenhäälestati umbes 15 000 *Microviridae* genoomil, mall ΦX174: 5,4 tuhat alust, 11 geeni, mitu kattuvat. Umbes 700 000 kandidaadist valiti 302, sünteesiti ja pandi kokku 285, elusaid *Escherichia coli* C kasvu pärssivaid faage saadi 16 — 12/227 Evo 1 disainist (5,3%) ja 4/58 Evo 2 disainist (6,9%). See on esimene kord, kui generatiivne mudel kirjutas terve toimiva viirusgenoomi.

**Fakt:** Nimetaja ja sarnasus kuuluvad arvu juurde. Sõltumatu analüüs (Oliver Crook, Oxford) leidis, et 16 elusat genoomi olid keskmiselt umbes 97% identsed ΦX174 malliga; lähima loodusliku genoomiga sarnasus 93,2–98,8%. Üheksa faagi säilitasid disainitud järjestuse, seitse said mutatsioone, osa eluks hädavajalikke. Samal ajal: 16 faagi kokteil ründas kahte antibiootikumiresistentset *E. coli* tüve, millega looduslik ΦX174 ega looduslike faagide kokteil hakkama ei saanud, ja osa disaine ületas looduslikku paljunemises.

**Loogika-tuletus:** Mõlemad laused on korraga tõesed ja turundus valib ühe. "AI kirjutas uue elu" jätab välja 97% sarnasuse ja 94,4% ebaõnnestumise. "AI ainult kopeeris malli" jätab välja resistentsuse murdmise, mida loodus ei teinud. Õige silt: **Fakt** — mudel kirjutab toimiva genoomi mallilähedases ruumis; **Teooria** — kas ta kirjutab toimiva genoomi kaugemal, suuremas, keerulisemas ruumis. Kontrollija siin on Petri tass: odav, täpne, kiire. Seepärast on tulemus päris.

**Fakt:** Kaitse oli andmete puudumine. Inimesi, loomi, taimi ja seeni nakatavad viirused jäeti Evo treeningandmetest välja, et mudel ei saaks neid disainida. Evo 2 kaalud, treening- ja järelduskood on avalikult väljas.

**Loogika-tuletus:** See on poliitika kaardi (fail 13) ja mälu paki (fail 18) kokkupuutepunkt: **kustutamine kui kaitse töötab ainult seni, kuni keegi andmeid tagasi ei pane.** Mudel on avatud, meetod on avaldatud, peenhäälestuse retsept on teada. Kaitse ei ole mudelis, vaid korpuses — ja korpus on kokkupandav. See ei ole väide, et keegi seda teeb; see on struktuuri kirjeldus. Oraakli raam vajab seepärast uut välja: **mida oraaklilt on tahtlikult ära võetud ja kes seda valvab.**

## 2. AlphaFold Kinome: 154,7 miljonit vastust, kaalud kinni

**Fakt:** 10. detsembril 2026 andsid Google DeepMind ja EMBL-EBI AlphaFoldi andmebaasi AlphaFold Kinome ennustused: 154 683 151 kinaasi–substraadi paari, 548 045 seriini ja treoniini fosforüülimiskohta, 1 303 kinaasi, kuus liiki (inimene, hiir, äädikakärbes, nematood, kaks pärmi). Kinaasid on ensüümid, mis lülitavad valke fosfaatrühma lisades sisse ja välja; EMBL-EBI järgi on üle 95% vaadeldud fosforüülimiskohtade vastutav kinaas siiani määramata. Töö on eeltrükk DeepMindi lehel, retsenseerimata; *Nature* teatas sellest 10. detsembril 2026.

**Fakt:** Mõõtmine on ausa nimetajaga. Välja jäetud inimese kohtadel (617 kohta, 935 kinnitatud interaktsiooni) pani Kinome õige kinaasi mediaanranki 12 kõigi 372 aktiivse inimese seriini/treoniini kinaasi seas; peptiidide skoorimismaatriksid panid ranki 33. Kõrgeima usaldustaseme korral mediaanrank 5, madalaima korral umbes 51 — madalaim tase on nimetatud hoidumiseks (abstain, hoidumine). Pärmi test: mudel treeniti ainult inimese ja hiire andmetel, aga lõhustuspärmis, mis lahknes imetajatest üle miljardi aasta tagasi, oli õige kinaasi mediaanrank 4 kõigi 109 aktiivse pärmi kinaasi seas, peptiidibaasjoon 17. Elusrakkude kontroll Francis Cricki instituudis: Ark1 kinaasi väljalülitamisel kadus fosforüülimine 16 kohal 14 valgus 15 minutiga; 11 kohta ei olnud varem Ark1-le omistatud; Kinome pani Ark1 esimeseks 8 kohal ja esiviisikusse 13 kohal 109 kandidaadist. Kaasautorid tegid katse, sõltumatut kordust ei ole.

**Fakt:** Andmed on CC BY-NC litsentsiga mitteäriliseks kasutuseks; mudeli kaalud, kood ja täismeetodid ei ole avaldatud, eeltrükk lubab need lõpliku publikatsiooniga. AlphaFoldi andmebaasis oli 29. novembril 2026 kokku 261 552 403 ennustatud mudelit võrreldes Protein Data Banki 263 889 katselise kirjega — umbes tuhat ennustust iga lahendatud struktuuri kohta.

**Loogika-tuletus:** Kinome on faili 23 mustri puhas kordus ühe astme võrra sügavamal. AlphaFold2: kood ja andmebaas vabad. AlphaFold 3: kood hiljem, kaalud mitteärilised, väljundit ei tohi treenimiseks kasutada. Kinome: ainult ette arvutatud vastused, kaalud ja kood ootel. **Oraakel liigub tööriistast teenuseks:** küsida tohib, küsijat ehitada ei tohi. Rank 12 ei ole avastus; see on labori töö nimekiri, mis on kaks kolmandikku lühem. Kes müüb 154,7 miljonit ennustust 154,7 miljoni avastusena, valetab nimetajaga — sama viga nagu failides 16, 23 ja 28. Aus lause: 154,7 miljonit järjestatud hüpoteesi koos usaldustasemega, millest kontrollitud on käputäis.

## 3. Agentne teadus: Robin, Co-Scientist ja rakkude hind

**Fakt:** *Nature* kogus septembris 2026 kokku kogu "Science in the age of agentic AI" (teadus agentse AI ajastul). Kaks põhitööd ilmusid mais 2026 kõrvuti: Co-Scientist (Gottweis jt, *Nature* 655, 487–496) ja Robin (Ghareeb jt, *Nature* 655, 497–505, FutureHouse).

**Fakt:** Robin sai sisendiks ainult fraasi "dry age-related macular degeneration" (kuiv vanusega seotud kollatähni degeneratsioon). Kolm agenti — Crow ja Falcon kirjanduseks (PaperQA2 peal), Finch andmeanalüüsiks — pakkusid mehhanismi (võrkkesta pigmendiepiteeli fagotsütoosi tugevdamine), järjestasid kandidaadid, pakkusid katsed, analüüsisid toorandmeid ja pakkusid järgmise ringi. Tulemus: ripasudiil, Jaapanis glaukoomi jaoks heaks kiidetud ROCK-inhibiitor, mida kuiva kollatähni degeneratsiooni vastu varem pakutud ei olnud, tõstis fagotsütoosi umbes 1,89 korda; lisaks KL001, ööpäevarütmi modulaator. Kinnitus rakukultuuris ja üle 60-aastase doonori esmastes inimese rakkudes. Füüsilised katsed tegid inimesed; protokollid ja kandidaatide ülevaatus olid inimese käes. Kood on avatud (Apache-2.0).

**Fakt:** Ablatsioon on paki kõige olulisem arv. Kui Crow ja Falcon asendati baasmudeliga o4-mini, oli 44,5% viiteid katsesoovituse kohta hallutsineeritud. Sama kandidaadiülesande peal andis OpenAI Deep Research 17 kandidaati, ükski ei olnud katses tabamus ja ROCK-i pärssimist ta ei pakkunud. Co-Scientisti leukeemiajuhtumis vaatasid onkoloogid üle 30 tipukandidaati, valisid laborisse viis, kolm vähendasid leukeemiarakkude elujõulisust; maksafibroosi juhtumis testiti 25 ravimit inimese maksa organoidides, kahel oli märkimisväärne mõju. Autorid ise nimetavad valideerimist esialgseks.

**Loogika-tuletus:** Siin on agentse teaduse aus joon ja see on sama mis failis 23, aga nüüd mõõdetuna. **Raamistik kannab, mudel üksi ei kanna:** 44,5% hallutsineeritud viiteid ilma otsinguagentideta tähendab, et "AI teadlane" ei ole mudel, vaid süsteem — otsing, järjestamine, katse, analüüs, inimene väravas. Robin ja Co-Scientist on liigi 3 (ettepanek laborile) tugev vorm: ettepanek on odav, kontroll on labor ja labori hind otsustab, kui palju ettepanekuid jõutakse kontrollida. AI Scientist (fail 23, liik 4) automaatne artikkel on sama idee nõrk vorm, sest seal automatiseeriti vorm, mitte kontroll.

**Tõenäoline:** Automaatlaborid nihutavad kontrolli hinda alla — 2026. aasta eeltrükid (SEA-Lab, AutoDNA) teatavad suletud ringist ja kümnetest tundidest järelevalveta tööst, aga arvud on eneseraportid ilma sõltumatu korduseta ja füüsilise käigu lõpetamise määrad jäävad alla 100% (86,7–96,0%). Silt jääb Tõenäoliseks, kuni sõltumatu labor sama kordab. Portaali ei lähe eneseraport faktina.

## 4. Matemaatika: kontrollija on inimene, kuni Lean seda ei ole

**Fakt:** Fail 23 jättis lahtiseks Gemini Deep Thinki IMO 2025 arvu teisese allika taha. Nüüd algallikast: DeepMind teatas 21. juulil 2025, et Gemini Deep Think lahendas viis ülesannet kuuest, 35/42 punkti, kulla tase; IMO koordinaatorid hindasid ja kinnitasid lahendused ametlikult, president Gregor Dolinar kinnitas tulemuse. Töö käis loomulikus keeles, ametlikest ülesannetest, võistluse ajapiiri sees. OpenAI teatas samast 35/42 tulemusest, aga hindasid endised medalistid, mitte IMO žürii. Ülesanne 6 jäi mõlemal lahendamata; viis inimest sai 42/42. 2026. aasta kohta väidavad kaks firmat 42/42 tulemust, IMO ei ole nende kohta avaldust teinud — see jääb firma väiteks, mitte faktiks.

**Loogika-tuletus:** Matemaatika õpetab kontrollija liike puhtalt. Lean-kontroll (AlphaProof, fail 23): kohtunik on reegel, vaidlus puudub, aga ülesanne tuleb enne formaalsesse keelde tõlkida ja arvutus kestab päevi. Loomuliku keele tõestus (Deep Think): kohtunik on inimene, hindamine on ametlik, aga süsteemi ennast ei valideerita — IMO kinnitas vastused, mitte mudelit ega protsessi. **Kontrollitavus ei ole jah/ei, vaid kes kontrollib, mida kontrollib ja kui palju see maksab.** See on portaali välja "kontrollija" täpsustus: reegel / homne ilm / labor / inimene-hindaja / firma ise.

## 5. Kontrollija hind: paki üldistus

**Loogika-tuletus:** Nelja liiki failist 23 saab nüüd ühe teljega järjestada — kontrolli hind ja aeg:

| Liik | Näide | Kontrollija | Kontrolli hind | Tõendi seis |
|---|---|---|---|---|
| Ennustamine arhiivi peal | AlphaFold, Kinome, ilm | labor / homne ilm | odav järjestus, kallis kinnitus | tugev, aga avatus kahaneb |
| Otsing täpse kontrollijaga | FunSearch, AlphaProof | reegel (hindaja, Lean) | odav ja täpne | tugev, kitsas |
| Ettepanek laborile | GNoME, Co-Scientist, Robin, Evo | labor / Petri tass | kallis, aeglane | keskmine, nimetaja otsustab |
| Automaatne teadlane | AI Scientist | keegi / hindaja | vorm odav, tõde kallis | nõrk |

Evo on tabelis liikumine: genoomi kirjutamine on ettepanek, aga Petri tass teeb kontrolli odavaks, seepärast on 16/285 tugev tulemus, mitte lubadus. GNoME on vastupidine: ettepanek on tohutu, kontroll (ahju, valmistamine, funktsioon) on kallis, seepärast vaidlus. **Järgmine laine tuleb sealt, kus kontroll odavneb** — automaatlabor, täpne hindaja, odav süntees — mitte sealt, kus mudel suureneb. See on ka RC Agent Playgroundi sild: agentide ühiskond ilma kontrollijata toodab artikleid; kontrollijaga toodab teadmist.

**Teooria:** Oraakel ei ole kümnes raam ainult teaduses. Sama struktuur — vastus ilma jututa, kindluskaart, kontrollija hind — kirjeldab ilmaennustust, krediidiskoori, meditsiinilist järjestust ja sõjalist sihtmärgi järjestust. Raam on üldine; teadus on koht, kus kontrollija on kõige ausam, seepärast paistab raam seal kõige selgemalt.

## 6. Eesti nurk: oraakli küsija, mitte oraakli omanik

**Fakt:** Tartu Ülikooli bakalaureusetöö (Caroline Lehes, juhendaja Maido Remm, 2025) kasutas AlphaFold2/ColabFoldi ja FoldSeeki, et tuletada bakteriofaagi Abava-2 hüpoteetilise valgu Abava-2_00027 võimalik funktsioon; faagi genoom sekveneeriti Tartu molekulaar- ja rakubioloogia instituudi geneetika rühmas, artiklit ei ole veel avaldatud. See on Evo loo Eesti peegel väikeses mastaabis: Eesti laboril on faag ja järjestus, struktuuri ennustab maailma oraakel.

**Tõenäoline:** Eesti teadus-AI seis on faili 23 järelduse kordus konkreetse näitega: küsija roll töötab, omaniku rolli ei ole ja mõõtmist (kui palju Eesti andmeid on masinloetav, litsentsiga, DOI-ga) ei ole ikka tehtud. Uut mõõtmist selles käigus ei leitud; ausalt nii öelda on parem kui plaani tulemuseks nimetada.

**Loogika-tuletus:** Väikeriigi oraaklipoliitika on kolm asja: andmed nii korras, et maailma oraaklid õpivad ka Eesti pealt; teadlased, kes oskavad vastust kontrollida (Petri tass, Lean, labor); ja litsentside lugemine enne, kui sõltuvus tekib — Kinome CC BY-NC ja AlphaFold 3 väljundikeeld tähendavad, et ärikasutus ja edasitreenimine on peremehe loal. Krati-raamis: kratt on hea, aga peremees on mujal.

## 7. Portaali väljad ja kaardid

Faili 23 väljadele lisandub kaks: **mida on tahtlikult ära võetud** (Evo treeningust kustutatud viirused; kes valvab) ja **kontrollija liik täpsemalt** (reegel / homne ilm / labor / Petri tass / inimene-hindaja / firma ise). Avatuse väli jääb kolmeks: kood / kaalud / väljund eraldi — Kinome tõestas, et vastused võivad olla avatud ja tööriist kinni.

`kaardid.json`: lisatud 2 kaarti algallikaga — Evo faagid (16/285, 97% sarnasus, kaitse kustutamisena) ja AlphaFold Kinome (154,7 miljonit ennustust, rank 12 vs 33, kaalud kinni, eeltrükk). Värav: 33/48 kaardil algallikas olemas.

## Lahtised küsimused

1. Kas Evo stiilis disain töötab kaugemal mallist ja suuremate genoomidega, või on 97% sarnasus praegune lagi? Järgmine *Science*/*Nature* töö otsustab, mitte lubadus.
2. Kas Kinome kaalud ja kood tulevad lõpliku publikatsiooniga, nagu eeltrükk lubab, ja mis litsentsiga?
3. Kas automaatlabori eneseraportid (SEA-Lab, AutoDNA) saavad sõltumatu korduse? Ilma selleta silt Tõenäoline ei tõuse.
4. Kui palju Eesti teadusandmeid on masinloetav DOI ja litsentsiga? Mõõtmine on ikka tegemata (failid 23, 32).

## Allikad (kontrollitud browser.search abil 2026-12-14)

- Evo faagid, *Science* 2026 kokkuvõte ja arvud (CAS): https://www.cas.org/resources/cas-insights/genome-scale-generative-design
- Evo faagid, 16/285 ja 97% sarnasus (IEEE Spectrum): https://spectrum.ieee.org/ai-designed-virus
- Evo faagid, kokteil ja treeningust välistamine (Smithsonian): https://www.smithsonianmag.com/smart-news/scientists-used-ai-too-design-new-viruses-the-technology-could-be-a-boon-for-medicine-but-experts-worry-about-harmful-pathogens-180989336/
- AlphaFold Kinome, 154,7 miljonit ja rank 12 vs 33: https://airadar.news/blockbusters/2026-12-11/alphafold-kinome/
- AlphaFold Kinome, *Nature* teade 10.12.2026: https://themorning.science/story/new-alphafold-model-maps-hidden-chemical-signals-in-cells-b4361f16ec2dabb3
- AlphaFold andmebaasi statistika 29.11.2026: https://proteiniq.io/guides/alphafold-statistics
- Robin, ripasudiil ja 44,5% hallutsineeritud viiteid: https://m.tomrochette.com/agents/automated-research/futurehouse-robin/
- Co-Scientist ja Robin, laboris kontrollitud juhtumid: https://akmaier.substack.com/p/where-ai-agents-have-delivered-in
- *Nature* kogu "Science in the age of agentic AI": https://www.nature.com/collections/dgghddeiag
- Gemini Deep Think IMO 2025, DeepMindi algteade 35/42: https://deepmind.google/blog/advanced-version-of-gemini-with-deep-think-officially-achieves-gold-medal-standard-at-the-international-mathematical-olympiad/
- Tartu Ülikooli bakalaureusetöö AlphaFold2 ja faag Abava-2: https://dspace.ut.ee/server/api/core/bitstreams/b5c0610e-3509-4f4e-a5a5-fe0dea2574ad/content
