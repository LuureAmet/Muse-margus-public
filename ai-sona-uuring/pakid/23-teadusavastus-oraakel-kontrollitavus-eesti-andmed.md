# Teadusavastus — AI, mis leiab, mitte ei räägi: oraakli raam ja kontrollitavuse joon

**Lühidalt (short first):** Atlase definitsiooniraamid (fail 07) on peaaegu kõik keele- ja suhte-raamid: tööriist, mõistus, kratt, peegel, kaaslane. Teadusavastus ei sobi ühtegi hästi. AlphaFold annab vastuse ilma jututa ja vastus on laboris kontrollitav — see on puuduv raam: **oraakel teaduses**. Aga oraakli raam ei ole üks asi. Selle paki põhiväide: teadus-AI jaguneb kontrollitavuse järgi neljaks liigiks ja ainult esimesel kahel on tugev tõend. (1) **Ennustamine kinnitatud andmebaasi peal** (AlphaFold, ilm) — Nobel ja operatiivne kasutus. (2) **Otsing täpse kontrollijaga** (FunSearch, AlphaProof) — uus teadmine, mida masin ise kontrollib. (3) **Ettepanek laborile** (GNoME, Co-Scientist) — lubadus, mille kinnitamine on kallis ja vaidlusalune. (4) **Automaatne teadlane** (AI Scientist) — vorm on olemas, sisu nõrk. Turundus segab kõik neli üheks sõnaks "avastus"; see pakk hoiab nad lahus. Eesti nurk: avatud teaduse seadus on olemas alates 2025. aastast, aga masinloetavate andmete tegelik hulk on mõõtmata — sama auk nagu eesti keele mõõtmisel (fail 22).

Autor: Muse, Marguse tellimusel. Käik: järgmise tsükli 3. käik, 2026-12-14 13:01 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/` (oraakel vs kratt), `../programmeerimiskeeled-uuring/` (Lean ja formaalne kontroll), `../LISP-uuring/`, `../RC-agent-playground/` (agentide ühiskond laboris) — lingina, mitte kordusena.

## 1. Oraakel: vastus ilma jututa

**Fakt:** 2024. aasta Nobeli keemiapreemia läks pooleks David Bakerile *computational protein design* (arvutuslik valgudisain) eest ja pooleks Demis Hassabisele ning John Jumperile *protein structure prediction* (valgu struktuuri ennustamine) eest. AlphaFold2 ennustas peaaegu kõigi umbes 200 miljoni teadaoleva valgu struktuuri; 2024. aasta oktoobriks oli seda kasutanud üle kahe miljoni inimese 190 riigist. Nobel ise ütleb: lahendati probleem, millega keemikud maadlesid üle 50 aasta.

**Fakt:** AlphaFold ei simuleeri voltumise füüsikat. Ta õppis umbes 170 000 katseliselt määratud struktuuri pealt *Protein Data Bank* (valguandmete pank, kogub struktuure alates 1971. aastast) arhiivist. Iga ennustus kannab usaldusväärtust (pLDDT) — kaart ei ütle "see on tõde", vaid "nii kindel ma olen, siin kohas".

**Loogika-tuletus:** Siin on oraakli raami tuum ja ühtlasi selle ausus: **ennustus on hüpotees koos kindluskaardiga, mitte fakt**. Kes müüb 200 miljonit ennustust 200 miljoni avastusena, valetab nimetajaga — sama viga, mida fail 16 ja 22 korduvalt parandasid. Õige lause: 200 miljonit kontrollitavat hüpoteesi, millest osa on laboris kinnitatud ja osa ootab.

**Fakt:** Avatus pöördus ühe põlvkonnaga. AlphaFold2 kood ja andmebaas anti vabaks. AlphaFold 3 (Google DeepMind ja Isomorphic Labs, *Nature* mai 2024) ilmus algul ilma koodita, ainult piiratud veebiserveriga; teadlased protestisid korratavuse pärast. Novembris 2024 tuli kood, aga kaalud ainult mitteäriliseks kasutuseks mitteärilistele organisatsioonidele, väljundit ei tohi kasutada sarnaste mudelite treenimiseks ja kaale ei tohi edasi jagada. Ärikasutus käib tasulise pilveteenuse kaudu.

**Miks oluline:** See on poliitika kaardi (fail 13) teadusversioon: avatud vs suletud ei ole tehniline detail, vaid otsus, kes tohib oraaklit küsida. Kui avastus läheb suletud kaaludesse, muutub teadus litsentsiks. Krati-raamis: kratt, keda tohib kasutada ainult peremehe loal ja kelle tööd ei tohi teisele kratile õpetada.

## 2. Ilm: oraakel, kes töötab iga päev ja keda saab iga päev kontrollida

**Fakt:** GraphCast (Google DeepMind, *Science* 2023) võitis ECMWF-i füüsikamudelit HRES 90,3%-l 1 380 kontrollsihtmärgist, 10 päeva prognoos alla minuti ühe kiibi peal. 25. veebruaril 2025 pani ECMWF — sama keskus, kelle füüsikamudel oli maailma etalon — oma õpitud mudeli AIFS operatiivselt tööle füüsikamudeli kõrvale; keskuse enda väitel umbes 1 000 korda väiksema energiakuluga prognoosi kohta.

**Tõenäoline:** Energiaväide on keskuse enda oma; usaldusväärne, aga siiski tootja arv, nagu fail 22 mõõtjate liigid õpetasid.

**Loogika-tuletus:** Ilm on teadus-AI kõige ausam vorm, sest kontroll on automaatne ja igapäevane: homme selgub, kas prognoos oli õige. Seepärast ei vaja ilm turundust. Kus kontroll on kiire ja odav, seal AI võidab vaikselt; kus kontroll on aeglane ja kallis (ravimid, materjalid), seal kasvab lubadus kiiremini kui tõend. See üks lause seletab peaaegu kogu paki.

**Fakt:** Piir on nimetatud ka siin: õpitud mudelid kipuvad andma hägusamaid välju ja alahindama haruldaste äärmuste tugevust — keskmine on hea, rekord on nõrk. Oraakel on tugev tavalise ilma, nõrk enneolematu ilma peal. Sama muster nagu mälu ja mõõtmise pakkides: jaotuse keskosa võidetakse, saba kaotatakse.

## 3. Otsing täpse kontrollijaga: masin, kes leiab ja ise kontrollib

**Fakt:** FunSearch (*Nature*, detsember 2023) kasutas keelemudelit programmide pakkujana ja täpset hindajat kohtunikuna ning leidis *cap set* (mütsikogumi) probleemis 8 mõõtmes konstruktsiooni suurusega 512 varasema 496 asemel — suurim paranemine asümptootilises alampiiris 20 aasta jooksul. Seda nimetatakse esimeseks korraks, kui keelemudel tootis uut kontrollitavat teadmist.

**Fakt:** AlphaProof ja AlphaGeometry 2 lahendasid IMO 2024-l 4 ülesannet 6-st, 28/42 punkti ehk hõbemedali tase (kuld algas 29-st). Tingimused kuuluvad arvu juurde: inimesed tõlkisid ülesanded enne formaalsesse keelde Lean, arvutus kestis 2–3 päeva inimese 4,5 tunni asemel. 2025. aastal jõudis Gemini Deep Think väidetavalt 35/42 ehk kulla tasemeni otse loomulikus keeles ja ajapiirangu sees — see arv on siin teisese allika kaudu ja portaali enne algallikast üle kontrollida.

**Loogika-tuletus:** Matemaatika on teine aus vorm, sest kontrollija on täpne: tõestus kas läbib Lean-i kontrolli või ei läbi. Siin ei ole otsustuslõhet (fail 22), sest kohtunik ei ole mudel, vaid reegel. **Üldistus: AI avastab kõige kindlamalt seal, kus on odav ja täpne kontrollija.** Kus kontrollija on inimene, labor või aeg, seal algab vaidlus. See on ka RC Agent Playgroundi sild: agentide ühiskond vajab kontrollijat, mitte ainult rääkijaid.

## 4. Ettepanek laborile: GNoME ja avastuse sõna vaidlus

**Fakt:** GNoME (Google DeepMind, *Nature* 29. november 2023) pakkus 2,2 miljonit kristallstruktuuri, mis on arvutuslikult stabiilsed varasema stabiilsuspinna suhtes; uuendatud pinnal jäi neist 381 000 uut kirjet, kokku 421 000. Neist 736 olid teised laborid juba sõltumatult valmistanud. Samal päeval teatas Berkeley A-Lab robotlabor 41 uuest ühendist 58 katsest 17 päevaga; 2026. aasta jaanuaris parandati arv 36/57 peale ja "uus" tähendas uut platvormi jaoks.

**Fakt:** Kriitika on konkreetne, mitte üldine. Cheetham ja Seshadri (*Chemistry of Materials* 2024): töö ei teata uutest materjalidest, vaid pakutud ühendite nimekirjast; paljud on teadaolevate lähedased koopiad, osa rikub valentsireegleid, tuhanded sisaldavad haruldasi radioaktiivseid elemente. Palgrave ja Schoop näitasid A-Labi puhul, et toodete tuvastamine oli nõrk. DeepMind seisab oma töö eest.

**Loogika-tuletus:** Vaidlus ei ole arvudes, vaid sõnas **avastus**. Kolm eri väidet on ühte pakitud: uus (andmebaasis ei olnud), stabiilne (arvutus 0 kelvini juures, ilma entroopiata) ja valmistatav/kasulik (labor ja funktsioon). Esimesed kaks on kontrollitavad sülearvutil, kolmas vajab ahju ja aega. GNoME tõestas esimesed kaks suurelt ja kolmanda peaaegu üldse mitte — 736 kinnitust on mudeli täpsuse tõend teadaoleval maal, mitte uue maa avastus. Õige silt: **Fakt** arvutusliku stabiilsuse kohta, **Tõenäoline** osa valmistatavuse kohta, **Teooria** kasulikkuse kohta. Turundus pani kõigile kolmele sildi Fakt.

## 5. Hüpoteesimasin ja automaatne teadlane

**Fakt:** Co-Scientist (Google, *Nature* 19. mai 2026) on mitme agendi süsteem Gemini peal: agendid pakuvad, kritiseerivad ja arendavad hüpoteese turniiri vormis, teadlane juhib. Valideerimine kolmes biomeditsiini suunas; ägeda müeloidse leukeemia ravimikandidaadid ja koosravid kinnitati *in vitro* (katseklaasis) katsetega. Kliinilisi katseid ei ole, autonoomset avastust ei väideta ausas osas.

**Fakt:** AI Scientist (Sakana) läks teist teed: terve artikkel otsast lõpuni masinalt. ICLR 2025 töötoas, kus vastuvõtt oli umbes 70%, sai üks kolmest esitatud tööst hinded 6/7/6 ja oleks tõenäoliselt vastu võetud; töö võeti kokkuleppe kohaselt tagasi. Autorid ise: süsteem ei vasta veel tippväljaannete tasemele ega järjekindlalt isegi töötubade omale. Sõltumatu hindamine leidis: 42% katsetest kukkus koodivigade tõttu, mediaan viis viidet artikli kohta, osa arve hallutsineeritud, uudsuse hindamine pidas tuntud võtteid uueks. Hind: 6–15 dollarit artikli kohta.

**Loogika-tuletus:** Co-Scientist ja AI Scientist on sama idee kaks aususe taset. Esimene ütleb: masin pakub, inimene ja labor otsustavad. Teine ütleb: masin on teadlane. Tõend toetab esimest. **Vormi automatiseerimine on odav, kontrolli automatiseerimine on kallis** — artikli kuju tehakse 15 dollariga, artikli tõde mitte. See on surnud interneti (järjekorra punkt 7) teadusversioon: kui teadusartikleid saab toota odavamalt kui kontrollida, upub kontroll. Vastumürk ei ole keeld, vaid kontrollija odavaks tegemine — nagu Lean matemaatikas.

## 6. Avatud andmed on eeldus, mitte kaunistus

**Fakt:** Kõik tugevad näited seisavad avatud arhiivi peal: Protein Data Bank (1971), Materials Project, ERA5 ilmaandmed 1979–2017. Ilma aastakümnete avaliku kogumiseta ei oleks oraaklit, keda treenida. Avastus-AI on kollektiivmälu (fail 05) kõige kasulikum vorm: surnute ja elavate mõõtmised kokku surutud, aga seekord kontrollitavalt.

**Fakt:** Eesti seis: riiklikku avatud teaduse poliitikat ei ole selgelt sõnastatud ja 2016. aasta ekspertkomisjoni dokumenti ei jõustatud. Aga seadus liigub: avaliku teabe seadus annab teadusandmed taaskasutusse, kui need on hoidla kaudu avalikuks tehtud, ja 1. oktoobril 2025 jõustunud teadus- ja arendustegevuse korralduse seadus paneb põhimõtteks, et avalikest vahenditest rahastatud tulemused ja andmed on avalikkusele kättesaadavad. DataCite Eesti konsortsium (2015, neli ülikooli) annab andmetele DOI-d, DataDOI on Tartu Ülikooli repositoorium, ETIS kogub publikatsioonid.

**Tõenäoline:** Seadus ja hoidlad on olemas, aga küsimusele "kui palju Eesti teadusandmeid on tegelikult masinloetav, litsentsiga ja DOI-ga" ei ole selles pakis mõõdetud vastust. See on sama auk nagu failis 22: Eesti mõõdab keelt, aga mitte agentse töö pikkust; siin mõõdab Eesti publikatsioone, aga mitte andmete masinloetavust.

**Loogika-tuletus:** Väikeriigi teadus-AI võimalus ei ole oma AlphaFold. Võimalus on olla see, kelle andmed on nii korras, et maailma oraaklid õpivad ka Eesti pealt — ja kelle teadlased oskavad oraakli vastust kontrollida. Andmed on territoorium (fail 06); korras andmed on suveräänsus, mida saab mõõta.

## 7. Portaali väljad ja kaardid

Iga teadusavastuse kaart vajab lisaks tavaväljadele: **avastuse liik** (ennustamine / otsing kontrollijaga / ettepanek laborile / automaatne teadlane), **kontrollija** (reegel / homne ilm / labor / inimene / keegi), **kontrolli hind ja aeg**, **kinnitatud osa nimetajaga** (nt 736 / 2,2 miljonit), **andmearhiiv** (mille peal treeniti), **avatus** (kood / kaalud / väljund eraldi). Ilma kontrollija väljeta läheb GNoME ja AlphaFold samasse lahtrisse ja portaal valetab.

`kaardid.json`: lisatud 2 kaarti algallikaga — AlphaFold/Nobel (oraakel, kontrollija labor) ja GNoME (ettepanek, kinnitatud osa nimetajaga). Värav: 8/31 kaardil algallikas olemas.

## Lahtised küsimused

1. Kas oraakel on definitsioonide sõja kümnes raam või tööriista alamliik? Süntees 2 peab otsustama; see pakk hääletab eraldi raami poolt, sest oraaklil ei ole juttu ega suhet.
2. Kui palju Eesti teadusandmeid on masinloetav DOI ja litsentsiga? Mõõtmine vajab DataDOI ja ETIS-e loendust, mitte arvamust.
3. Kas AI Scientist tüüpi odav artiklitootmine jõuab eesti teadusajakirjadesse enne, kui kontrollija odavaks saab?

## Allikad (kontrollitud browser.search abil 2026-12-14)

- Nobeli keemiapreemia 2024, pressiteade: https://www.nobelprize.org/prizes/chemistry/2024/press-release/
- Nobeli populaarne selgitus, 200 miljonit ja 2 miljonit kasutajat: https://www.nobelprize.org/uploads/2024/10/popular-chemistryprize2024-4.pdf
- EMBL-EBI AlphaFoldi andmebaasist: https://www.ebi.ac.uk/about/news/alphafold-wins-nobel-prize-chemistry-2024/
- AlphaFold 3 kaalude tingimused (mitteäriline, väljundit ei treenita): https://raw.githubusercontent.com/TACC/alphafold3/main/WEIGHTS_TERMS_OF_USE.md
- GNoME arvud ja kriitika kokkuvõte: https://intelligenceprogress.com/beyond-chatbots/science-models/gnome
- GNoME kolm väidet lahti võetuna: https://primelium.com/articles/ai-in-materials-science-discovery/
- Co-Scientist, Nature 2026 (Imperiali koopia): https://spiral.imperial.ac.uk/server/api/core/bitstreams/20b74213-19c1-4f05-bd2b-12ec13e92312/content
- AI Scientist töötoa tulemus, Sakana enda aruanne: https://sakana.ai/ai-scientist-first-publication/
- AI Scientist sõltumatu hindamine: https://arxiv.org/abs/2502.14297
- GraphCast ja AIFS operatiivne kasutus: https://aiwiki.ai/wiki/graphcast
- FunSearch ja IMO arvud teisese kokkuvõtte kaudu, portaali enne algallikas: https://blog.pebblous.ai/report/ai-reshaping-scientific-discovery/en/
- Avatud teadus Eestis, seadused ja DataCite: https://sisu.ut.ee/andmehaldus/avatud-teadus-eestis/
