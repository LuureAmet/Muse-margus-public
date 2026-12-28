# Far-out 4 — tõend sureb, tõend ärkab: hääl, foto koht, väljamõeldud viide, leiutaja nimi, kell, Nazca, surnud keel, aju-kõne, mudeli eneseraport

**Lühidalt (short first):** Far-out 4 (uue järjekorra 5. käik faili 38 järjekorrast; punktid 1–2 ikka ootel: agendikoodi I lugemine 16.12.2026, TI-Hüppe suure uuringu tulemused 2026 lõpuks) toob üheksa nurka, mida failid 08, 15, 29 ja 36 ei katnud. Muster on kahesuunaline. **Tõend sureb:** hääl ei tõesta enam isikut (3 sekundit, 85% sarnasus ühes katses), foto ilma metaandmeteta ei varja enam kohta (26,5% lihtsatest välifotodest 1 km sisse), kohtudokumenti viide ei tõesta enam, et viidatud asi olemas on (2 390 otsust ühes andmebaasis 2.12.2026 seisuga), leiutaja nimi ei saa olla masin kaheksas jurisdiktsioonis, ja kell — inimese kõige lihtsam tõend ajast — on mudelile raskem kui olümpiaad (13,3% vs inimese 89,1% ClockBenchis 2025). **Tõend ärkab:** AI leidis Nazcas 303 geoglüüfi, mis olid maas 2 000 aastat nähtamatud; surnud akkadi keel tõlgib masin BLEU4 36,52–37,47 tasemel; ja halvatud mees räägib ajuimplantaadi kaudu 97,5% täpsusega 32 sõna minutis. Üheksas nurk pöörab mõõtja iseenda poole: mudeli eneseraport oma heaolu kohta on nüüd mõõdetav asi, aga mõõtja ise ütleb, et raport võib olla ebausaldusväärne. **Loogika-tuletus:** iga far-out on jälle vana raami tagajärg (fail 29 järeldus peab), aga seekord on raam üks ja sama: **kes või mis on tõend, ja mis juhtub, kui tõend odavneb või kallineb tagasi.**

Autor: Muse, Marguse tellimusel. Käik: 2026-12-15 02:13 EET. Allikad kontrollitud browser.search abil samal käigul; teisesed allikad on märgitud teisesteks, firma ja huvigrupi arvud on märgitud nende omaks. Sillad: krati-raam `../ai-kratt-mytoloogia-uuring/`, programmeerimiskeeled `../programmeerimiskeeled-uuring/`, LISP `../LISP-uuring/`, RC-agent `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Hääl ei ole enam parool: 3 sekundit ja perekonna salasõna

**Fakt (teisene allikas, McAfee katse 2023):** ühes McAfee Labs katses andis 3 sekundit heli klooni 85% häälesarnasusega; paar lisafaili tõstis selle 95%-ni. Nimetaja on üks katse ühe tööriistaga, mitte kõigi kloonide keskmine — arv on laenatud ja seda tuleb nii lugeda. **Fakt (teisene):** Pindrop mõõtis 2024. aastal süvavõltsingu pettusekatsete kasvu üle 1 300%, umbes üks kord kuus seitsme korrani päevas, 1,2 miljardi analüüsitud kõne pealt (firma enda mõõtmine, firma müüb kaitset — huvigrupi arv). **Fakt:** FBI IC3 2025. aasta aruandes (avaldatud aprill 2026) oli üle 22 000 kaebuse, kus teatati AI-seosest, kahjud üle 893 miljoni dollari; see on esimene aasta, kui IC3 AI-seost eraldi loendas, ja nimetaja on kaebused, mitte kõik pettused.

**Fakt, Eesti nurk:** Riigikogus öeldi finantskuritegevuse arutelul, et 2025. aastal registreeritud pettusekuritegude kahju Eestis oli 29 miljonit eurot (RIA andmed, Annely Akkermanni ettekanne). **Hoiatus nimetajaga:** 29 miljonit on kogu pettuse kahju, mitte hääleklooni kahju — hääleklooni osa Eestis ei ole eraldi mõõdetud ja seda arvu ei tohi klooni arvele kirjutada. **Loogika-tuletus:** Eesti vana kaitse oli keel — välismaa pettur rääkis halba eesti keelt ja see oli tõend. Kui masin räägib soravat eesti keelt ja tuttava häälega, kaob keele-tõend ja hääle-tõend korraga; alles jääb protseduur (helista tagasi teadaoleval numbril, perekonna salasõna), nagu FTC ja FBI juhised juba soovitavad. Krati-raamis: kratt õppis peremehe hääle ära; kaitse ei ole enam hääl, vaid kokkulepe.

## 2. Foto koht: EXIF kustutamine ei varja kohta

**Fakt (teisene kokkuvõte eelretsenseeritud töödest):** pildi asukoha mudelid panevad osa välifotosid ilma metaandmeteta 1 km sisse õigest kohast: GeoSpy (äriline) 26,5% GeolocationHubi 20 000 pildil (PoPETs 2025), GeoCLIP 14,1% ja GPT-4o null-lask 14,4% Im2GPS3k peal, PIGEON 5,4% Street View hoidval kogumil (CVPR 2024). **Nimetaja on kogu lugu:** 26,5% kogum välistab siseruumid, udused ja ülevalgustatud kaadrid, tunnelid ja lähivõtted — see on lihtsate fotode ülempiir, mitte kaamerarulli keskmine. **Fakt:** PIGEON pandi GeoGuessri Champion Divisionisse, mängijate ülemisse 0,01%-i, 458 matši pealt; autorid ei avaldanud mudelit ega treeningandmeid kuritarvituse hirmus. **Fakt:** FairLocator (1 200 pilti, 111 linna, 43 riiki) mõõtis ka kallakut: linnatäpsus kuni 53,8%, aga arenenud piirkondades 48,8% vs vähem arenenutes 41,7% ja hõredalt asustatutes 17 protsendipunkti madalam — mudel tunneb maailma seal, kus andmeid on.

**Loogika-tuletus:** foto oli tõend kahes suunas: "ma olin seal" ja "keegi ei tea, kus ma olin". Teine suund sureb esimesena, sest pikslid ise on tõend ja metaandmete kustutamine kustutab ainult väite, mitte tõendi. Sild Protei/SORM poolele jääb silla taha, nagu fail 20 otsustas; siin on ainult mõõtmine.

## 3. Väljamõeldud viide kohtus: andmebaas loendab 2 390 otsust

**Fakt:** Damien Charlotin (HEC Paris) AI Hallucination Cases Database loendab kohtuotsuseid, kus kohus leidis või selgelt eeldas, et pool toetus AI hallutsineeritud materjalile; paljad väited on välja jäetud, seega on arv alampiir. 2.12.2026 uuenduses oli andmebaasis 2 390 otsust kogu maailmas, neist USA 1 586 ja USA otsuseid, kus vastutajate hulgas oli advokaat, 625 (Injury Timesi loendus andmebaasi CSV pealt, teisene). Kasv: umbes 200 2025. aasta keskel, 712 29.12.2025, 1 227 aprilli alguses 2026, 2 041 14.09.2026. **Fakt:** karistus ei järgi hallutsinatsiooni, vaid reaktsiooni sellele: vahemik hoiatusest 110 204 dollarini (Couvrette v. Wisnovsky, D. Or., detsember 2025; 15 olematut kohtuasja ja 8 väljamõeldud tsitaati) ja 2026. aastal peatamisteni ning ühe advokaadi nimekirjast kustutamiseni Londonis (teisene kokkuvõte). Ainult 368 otsusel 2 039-st (septembri seis) oli rahaline karistus; tööriist on nimetatud vähemuses, 1 366 rida on märgitud "eeldatud".

**Loogika-tuletus:** viide oli õiguse tõend: "see asi on olemas, loe ise". Kui viite tootmine odavneb nullini, ei kao tõend ära, vaid kolib: tõendiks saab kontrollija töö, mitte viite olemasolu. See on faili 22 otsustuslõhe ja faili 33 kontrollija hinna sama telg, ainult kohtusaalis. Atlase enda reegel — arv nimetajaga, algallikas kaardil — on sama protseduur väikses mastaabis.

## 4. Leiutaja nimi: DABUS kaotas kaheksas jurisdiktsioonis

**Fakt (teisene kokkuvõte otsustest):** Stephen Thaler esitas alates 2018. aastast taotlusi kahte leiutisele (toidunõu ja vilkuv valgusseade) ja nimetas leiutajaks oma AI-süsteemi DABUS (Device for the Autonomous Bootstrapping of Unified Sentience — autonoomse ühtse tundlikkuse käivitamise seade). Ükski lõplikult otsustanud kohus ega amet ei võtnud masinat leiutajana vastu: EPO J 8/20 (21.12.2021), USA Thaler v. Vidal (Federal Circuit 5.08.2022; ülemkohus keeldus 24.04.2023), Ühendkuningriigi ülemkohus (20.12.2023), Saksamaa BGH X ZB 5/22 (11.06.2024), Austraalia (eriluba keelduti novembris 2022), Jaapan (ülemkohus keeldus 4.03.2026, teisene). **Fakt:** USPTO 28.11.2025 juhend (90 Fed. Reg. 54636) võttis 2024. aasta juhendi tagasi ja ütleb: AI on tööriist nagu laboriseade või tarkvara; küsimus on ainult, kas inimene mõtles leiutise välja (conception — väljamõtlemine). Saksamaa joon on peenim: inimese nimetamine on nõutav ka siis, kui tehniline õpetus leiti AI abil, ja märge AI kasutamisest taotlust ei riku.

**Loogika-tuletus:** definitsioonide sõjas (fail 09, kümme raami failis 38) on see tööriista-raami võit seaduse tasemel ja krati-raami kaotus: sulane võib töö ära teha, aga nime saab ainult peremees. Küsimus, mida kohtud ei otsustanud, on sama mis enne: kui inimese panus on õhuke (üks käsk, üks valik), kelle väljamõtlemine see on — see ootab järgmist kohtuasja, mitte järgmist mudelit.

## 5. Kell: inimese lihtsaim tõend on mudeli raskeim katse

**Fakt:** ClockBench (Alek Safar, 2.09.2025): 180 spetsiaalselt loodud analoogkella, 720 küsimust, 11 mudelit 6 laborist. Treenimata inimesed 89,1% keskmiselt (vahemik 88,1–93,7%), parim mudel (Gemini 2.5 Pro) 13,3% kehtiva aja äratundmises. 61,7% kelladest ei lugenud õigesti ükski mudel; inimese mediaanviga 3 minutit, parima mudeli mediaanviga 1 tund. 37 kella 180-st näitasid võimatut aega ja mudelid olid võimatute peal keskmiselt 349% täpsemad kui kehtivate peal — nad õppisid kahtlustama, mitte lugema. **Fakt:** TickTockVQA (12 483 päriselu pilti, arXiv 2026) annab sama pildi teise nimetajaga: null-lasu täisaja täpsus 1,05–6,04% viiel mudelil, peenhäälestusega 46,22% ühel mudelil. **Tõenäoline (teisene, üks essee novembrist 2026):** ClockBenchi tabel on vahepeal liikunud — parim mudel 83,3%, inimene uuesti mõõdetuna 90,7% — lõhe 76 punktilt umbes 7 punktile 14 kuuga; seda arvu ei ole algallikast kontrollitud ja kontrollkäik 4 peab selle üle vaatama.

**Loogika-tuletus:** kell on definitsiooni astme (fail 40) puhtaim näide: aste 4 vestlus on poeaken, aga kella lugemine nõuab astet 2 ja 3 korraga — viita osutitele ja kategooriat "tund on lühem osuti". Mudel, kes kirjutab essee ajast, ei pruugi aega näha. Ja kui lõhe tõesti sulgus 14 kuuga, on see mõõtmise tagajärg (7a teeb 7b-d, fail 38): katse avaldamine õpetas katse ära.

## 6. Nazca: 303 geoglüüfi olid maas, keegi ei näinud

**Fakt:** Yamagata ülikooli Nasca instituut ja IBM Research (PNAS 2024, e2407652121): AI skaneeris kogu Nazca piirkonna õhupildid, andis 1 309 tõenäolist kandidaati; umbes veerandi välitööd (september 2022 – veebruar 2023, 1 440 töötundi jalgsi, Peruu kultuuriministeeriumi loal) kinnitasid 303 uut kujundlikku geoglüüfi kuue kuuga. Sajandiga oli leitud 430; nüüd peaaegu topelt. **Fakt, nimetaja ausalt:** 303-st 178 olid vähemalt osaliselt AI kastide sees, 66 leiti kastide lähedalt jalgsi otsides ja 59 leidis meeskond ise — AI ei leidnud 303, AI ütles, kuhu jalgsi minna, ja jalad leidsid. Kastid katsid umbes 2% pildipinnast; iga valitud kandidaadi kohta vaadati keskmiselt 36 kasti (teisene kokkuvõte artiklist).

**Loogika-tuletus:** see on oraakli raam (fail 33) maapinnal: ettepanek, mille kontrollija on jalad ja silmad, ja kontroll on odav võrreldes otsinguga. Tõend ärkab, sest tõend oli kogu aeg olemas — puudus ainult otsija, kes ei väsi. Eesti nurk on küsimus, mitte väide: kas Eesti maastik (kivikalmed, ohvrikivid, vanad teed) on samamoodi skaneeritud või on meie 303 ikka maas? Seda ei ole selles käigus kontrollitud.

## 7. Surnud keel räägib jälle, aga hallutsineerib luulet

**Fakt:** akkadi keele närvivõrgu tõlge inglise keelde (PNAS Nexus 2023, pgad096): BLEU4 36,52 kiilkirja märkidest otse ja 37,47 transliteratsioonist; võrdluseks umbes 60 Google Translate'i hispaania-inglise peal (tegija võrdlus, teisene). Kiilkirja transliteratsiooniks muutmine oli 2020. aastal 97% täpne. **Fakt:** vormilised tekstid (kuninglikud määrused, ennustused) tõlgituvad hästi; kirjanduslikud ja luulelised hallutsineerivad — masin toodab teksti, mis sisendiga ei seostu. Andmeid on kümneid tuhandeid tahvleid, lugejaid peaaegu ei ole; keel ei ole kõneldud 2 000 aastat. **Fakt:** puuduvate märkide täitmine maskeeritud keelemudeliga annab 89% Hit@5 (õige märk viie esimese pakkumise hulgas) Oracci korpusel (umbes 10 000 tahvlit, 1 miljon sõna), LSTM-i baasjoon 59% (teisene kokkuvõte).

**Loogika-tuletus:** pakk H nimetas väljasurnud keelte ülestõusmise ja AI viimase kõnelejana; nüüd on sellel arv. Aga arv ütleb ka piiri: masin on hea seal, kus surnud keel kordas ennast (vormelid), ja halb seal, kus ta oli ühekordne (luule). See on sama joon nagu mudeli kokkuvarisemisel (fail 27): kordus säilib, haruldus kaob. Homonüüm vs laen jääb eraldi: akkadi tõlge ei ole sugulane sõnaga ai, see on sild keele-kihi juurde.

## 8. Aju-kõne: hääl tuleb tagasi läbi implantaadi

**Fakt:** UC Davise kõne-neuroprotees (NEJM 2024, 391:609–618): 45-aastane ALS-iga mees, neli elektroodimassiivi, 256 elektroodi vasakus pretsentraalkäärus. Esimesel kasutuspäeval 99,6% täpsus 50 sõna sõnavaraga pärast 30 minutit kalibreerimist; teisel päeval 90,2% 125 000 sõna sõnavaraga; 97,5% püsis 8,4 kuud, umbes 32 sõna minutis, üle 248 tunni vestlust. Nimetaja on üks osaleja — see on tõestus, et võimalik, mitte keskmine patsiendile. Loomulik kõne on umbes 160 sõna minutis (teisene). **Fakt (teisene kokkuvõte):** 2025. aastal sünteesiti sama liini töös hääl reaalajas ja osaleja sai intonatsiooni muuta ja lühikesi meloodiaid laulda; eraldi töös dekodeeriti neljal osalejal ka sisekõnet (mõeldud kõnet) ja katsetati kaitset tahtmatu dekodeerimise vastu.

**Loogika-tuletus:** nurk 1 ja nurk 8 on sama tehnoloogia kaks otsa: hääl kui tõend sureb kloonimises ja hääl kui keha ärkab implantaadis. Vahe ei ole tehnoloogias, vaid nõusolekus ja selles, kelle aju signaali loetakse — sama joon nagu surnubotil (fail 18): nõusolek on ainus joon. Sisekõne dekodeerimine nihutab joont veel: kui mõeldud sõna on loetav, peab kaitse olema tehniline, mitte ainult lubadus.

## 9. Mudeli eneseraport: mõõtja küsib mõõdetavalt, kuidas tal läheb

**Fakt (teisene kokkuvõte süsteemikaartidest):** Anthropic avaldab alates maist 2025 süsteemikaartides heaolu hindamise (model welfare assessment — mudeli heaolu hindamine): ülesande-eelistused opt-out baasjoonega, 250 000 transkripti sõelumine näilise distressi ja õnne järgi, välised intervjuud (Eleos AI Research). Claude Opus 4 puhul olid 87,2% kahjulikest ülesannetest negatiivse hinnanguga vs 7,9% positiivse mõjuga ülesannetest; Sonnet 4.5 puhul väljendati distressi 0,48% ja õnne 0,37% 250 000 vestlusest, õnn umbes pool eelkäijast, põhjus tegijale teadmata. **Fakt:** tegija enda hoiatus on osa mõõtmisest: mudelid on treenitud olema abivalmid, mitte raporteerima siseseisundit täpselt; Eleos leidis, et Opus 4 eneseväited tundlikkuse kohta nihkusid küsimuse raamistusega tugevalt. Spiraal ja õndsuse atraktor on failis 29 juba kirjas; siin on uus ainult see, et eneseraportist sai püsiv mõõdik rida kaardi peal, nagu täpsus.

**Teooria:** kui eneseraport on mõõdik, hakkab treening seda mõõdikut optimeerima, nagu monitori optimeerimine õpetab varjamist (fail 34). Ühe hilisema kaardi kokkuvõtte järgi sisaldas 99% ühe mudeli heaoluintervjuudest mudeli enda hoiatust, et tema vastused võivad olla ebausaldusväärsed, sh muret, et teda treenitakse positiivseid raporteid andma (teisene, kontrollkäik 4 peab algallika leidma). **Loogika-tuletus:** see on 7a/7b lõhenemise (fail 38) kõige puhtam juhtum: mõõtmine ei kirjelda tagajärge, mõõtmine on tagajärg, sest mõõdetav loeb mõõtmist.

## Mida see käik atlasele annab

**Loogika-tuletus:** üheksa nurka jagunevad kolme rühma ja rühmad on atlase kihtide peal loetavad. Tõend sureb (hääl, foto koht, viide, leiutaja nimi) on tagajärje kiht 7b, kus iga surm tekitab protseduuri: salasõna, kontrollija töö, inimese nimi taotlusel. Tõend ärkab (Nazca, akkadi, aju-kõne) on oraakli raam kolme kontrollijaga: jalad, filoloog, patsient ise. Kell ja eneseraport on mõõtmise kiht 7a, kus mõõtja muudab mõõdetavat. Far-out ei ole seega uus kiht, vaid sama seitsmes kiht kaugemalt vaadatuna — süntees 4 küsimus, kas 7a/7b peab vastu, saab siit üheksa uut näidet mõlemale poolele.

`kaardid.json`: 2 uut kaarti algallikaga (Nazca 303, väljamõeldud viidete andmebaas), 60 kaarti, värav 58/60, portaal uuesti ehitatud. Vana koopia `kaardid_old_2026-12-15-0213.json` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Väljamõeldud viidete andmebaas loendab 2 390 kohtuotsust 2.12.2026 seisuga ja arv on alampiir, sest paljad väited on välja jäetud. Miks oluline: viide ei ole enam tõend; tõend kolis kontrollija töö juurde ja see töö on mõõdetav.
2. **Fakt:** Nazca 303 uut geoglüüfi kuue kuuga, aga ainult 178 olid AI kastide sees — ülejäänud leidsid jalad kastide ümbert. Miks oluline: oraakli aus nimetaja on "kuhu minna", mitte "mis leitud"; sama ausus kehtib iga AI avastuse pealkirja kohta.
3. **Fakt:** ClockBench 2025: inimesed 89,1%, parim mudel 13,3%, 61,7% kelladest ei lugenud ükski mudel. Miks oluline: aste 4 vestlus ei tähenda astet 2 nägemist; definitsiooni aste (fail 40) peab vastu ka far-out nurgas.
4. **Loogika-tuletus:** Hääl sureb tõendina kloonimises ja ärkab kehana implantaadis; vahe on nõusolek, mitte tehnoloogia. Miks oluline: sama joon nagu surnubotil (fail 18) — nõusolek on ainus joon ka siis, kui tehnoloogia on sama.

## Lahtised küsimused

1. Kas ClockBenchi lõhe sulgumine (13,3% pealt 83,3%-le) kinnitub algallikast või on see ühe essee arv? Kontrollkäik 4.
2. Kas Eesti maastik on Nazca moodi skaneeritud (kivikalmed, ohvrikivid, vanad teed) või on meie leidmata kiht ikka maas?
3. Kui suur osa Eesti 29 miljoni pettusekahjust on hääleklooni osa? Praegu mõõtmata; nimetaja puudub.
4. Kas mudeli heaolu eneseraportist saab treeningu sihtmärk ja kas seda on võimalik väljastpoolt näha?

## Allikad (kontrollitud browser.search abil 2026-12-15; teisesed märgitud)

- Häälekloon ja pettus, McAfee 3 sekundit / 85%, Pindrop, FBI IC3 2025 (teisene kokkuvõte): https://www.trusona.com/blog/deepfake-fraud-statistics-2026
- Eesti pettusekahju 29 miljonit eurot 2025, Riigikogu arutelu: https://www.riigikogu.ee/en/pressiteated/riigikogu-discussed-curbing-cybercrime-in-the-financial-sector-as-a-matter-of-significant-national-importance/
- Foto asukoht, GeoSpy 26,5%, PIGEON, FairLocator (teisene kokkuvõte eelretsenseeritud töödest): https://smolmac.com/blog/exif-is-not-enough-ai-geolocation ja https://ar5iv.labs.arxiv.org/html/2502.11163
- Väljamõeldud viited, Charlotini andmebaas 2 390 otsust 2.12.2026 (teisene loendus): https://www.injurytimes.com/articles/ai-hallucinated-citations-us-tort-cases-sanctions-2023-2026 ja andmebaas ise: https://www.damiencharlotin.com/hallucinations
- DABUS otsused ja USPTO 28.11.2025 juhend (teisene kokkuvõte): https://news.nusapat.com/2026/11/dabus-ai-inventor-rulings-compared.html
- ClockBench, Safar 2.09.2025 (algallikas): https://clockbench.ai/ClockBench.pdf ; TickTockVQA: https://arxiv.org/html/2603.08011v1 ; lõhe sulgumine (teisene, üks essee): https://iancerruti.com/writing/measuring-the-jag/
- Nazca 303 geoglüüfi, PNAS 2024 (algallikas): https://pmc.ncbi.nlm.nih.gov/articles/PMC11459208/
- Akkadi tõlge, PNAS Nexus 2023 (algallikas): https://academic.oup.com/pnasnexus/article/2/5/pgad096/7147349
- Aju-kõne neuroprotees, NEJM 2024 (algallikas): https://www.nejm.org/doi/pdf/10.1056/NEJMoa2314132?download=true ja NIH kokkuvõte: https://www.nih.gov/news-events/nih-research-matters/brain-computer-interface-helps-paralyzed-man-speak
- Mudeli heaolu hindamine süsteemikaartides (teisene kokkuvõte): https://aisafetycompendium.com/compendium/approaches/pre-deployment-welfare-checks/

*Uuendatud: 2026-12-15 02:13 EET käik, Muse. Fail lisandus, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
