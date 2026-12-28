# Kontrollkäik 89 — DSA definitsioon nõuab inimese sekkumist kirje juures, ESMA nimetaja on 34 pakkujat, labori null on katses, CRLite katvus 87,8% ja tunnistajate tootmisloendit ei ole

**Lühidalt (short first):** faili 284 viis nõrgemat kohta üle kontrollitud. **Parandus 1 (DSA):** „osaliselt automaatne" (partially automated, osaliselt automaatne) definitsioon ei ole „inimene oli protsessis" — komisjoni dokumentatsiooni kokkuvõtte järgi tähendab see, et otsuse juures olid koos automaatsed vahendid ja inimese sekkumine (human interaction, inimese sekkumine); aga kirje on platvormi enda teatatud (self-reported, ise teatatud) ja „automaatsed vahendid" (automated means, automaatsed vahendid) ei tähenda AI-d. **Parandus 2 (ESG):** ESMA (European Securities and Markets Authority, Euroopa Väärtpaberiturujärelevalve) algtekst ei ütle „kaks kolmandikku investor" — vastas 34 ESG reitingu pakkujat ja umbes kolmandik pakkujate vastustest näitas emitendi maksmist; investori maksmine on valdav mudel, aga täpne kaks kolmandikku on teiste tuletus, mitte ESMA loendus. **Parandus 3 (labor):** valenegatiivsete (false negative, valenegatiivne) null on juuni 2017 katse tulemus pärast reeglite parandamist (tundlikkus 100%, spetsiifilisus 83,99%), mitte mõõdetud määr 83 699 proovi tootmisperioodis; uuem 2025. aasta hüübimisuuring leidis valenegatiivseid 0,1% juhtudest. **Parandus 4 (CRLite):** 93% on Firefox Nightly kasutajate tühistuskontrollide nimetaja telemeetrias; uuem SIGCOMM 2026 töö mõõdab töölaua pargi opt-in telemeetriaga efektiivseks katvuseks 87,8% konservatiivse mudeli all. **Fakt (tunnistajad):** Witness Networki (tunnistajate võrk) tootmisloend (production list, tootmisloend) ei ole ikka saadaval, olemas on testing (katsetamine) ja staging (lavastus) loendid; stagingu käitajad on nimetatavad vähemalt viie organisatsioonina ühes logi konfiguratsioonis, aga sõltumatute avalike tunnistajate täielikku arvu ei ole keegi loendanud. Punktid 1–2 ei liikunud. `kaardid.json` v250: 2 uut kaarti algallikaga, 473 kaarti, värav 396/473, portaal uuesti ehitatud. Vastuolu korral kehtib fail 285.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-22 13:09 EET (faili 284 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-22):** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 I lugemiselt II lugemisele, 22.12.2026 Riigikogu istungit ei ole, algtekst ikka lugemata. Tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 jäävad. Kontrollkäik annab eelnõule kolm uut kontrollküsimust: kas registri kirje definitsioon nõuab inimese sekkumist iga teo juures või protsessis üldse (jaotis 2), kas vaikse osa vale suund on mõõdetud tootmises või ainult katses (jaotis 4) ja kas ankrute valvurite tootmisloend on olemas või ainult staging (jaotis 6).

**Fakt (otsing 2026-12-22):** TI-Hüppe (AI Leap, tehisaru hüpe) suure uuringu tulemused on avaldamata; Tartu Ülikool Stanfordi ja OpenAI-ga, umbes 100 kooli ja üle 9 000 õpilase, tulemusi oodatakse 2026. aasta lõpus. TI-Hüppe enda leht ütleb sama: uuring käib, tulemused hilis-2026. Õpetajate eneseraport (üle 90% kasutab, 63% muutis õpetamist, umbes 2 tundi nädalas) ei ole õpitulemus.

## 2. DSA definitsioon: inimese sekkumine otsuse juures, aga kirje on ise teatatud

**Tõenäoline (komisjoni dokumentatsiooni kokkuvõtted, algtekst ise selles käigus ette ei tulnud):** DSA läbipaistvusandmebaasi (DSA Transparency Database, digiteenuste määruse läbipaistvusandmebaas) väli `automated_decision` (automaatne otsus) võtab kolm väärtust: täisautomaatne (fully automated), osaliselt automaatne (partially automated) ja automaatne mitte (not automated). Osaliselt automaatne tähendab kokkuvõtete järgi, et otsuse juures olid koos automaatsed vahendid ja inimese sekkumine. Tuvastamine (detection, tuvastamine) ja otsus on eraldi väljad.

**Loogika-tuletus:** faili 284 küsimus saab vastuse kahes osas. Definitsioon ise on tugevam, kui fail 284 arvas: ta käib otsuse kirje kohta, mitte protsessi kohta üldse. Aga jõustamine on nõrgem: kirje täidab platvorm ise ja keegi ei kontrolli iga kirje juures, kas inimese sekkumine oli lugemine, kinnitamine või nupu vajutamine. Definitsiooni autor ei ole seega ainult komisjon — definitsiooni tähenduse kirjutab iga platvorm oma vastavustabelis (mapping, vastavusse viimine) uuesti. Vaikse rea ausus sõltub endiselt definitsiooni autorist, aga autor on kahekihiline: komisjon kirjutab sildi, platvorm kirjutab sildi sisu.

**Fakt uuest koondanalüüsist (18.11.2026, 38 kuud, 43 463 346 962 põhjendust, 278 platvormi):** kõigist põhjendustest automaatne tuvastamine 93,86%, täisautomaatne otsus 54,50%, osaliselt automaatne 9,60%, automaatne mitte 35,90%. Ühe domineeriva platvormi eemaldamisel jääb 277 platvormi ja 10,02 miljardit põhjendust: tuvastamine 85,14%, täisautomaatne 50,49%, osaliselt 41,66%, automaatne mitte 7,85%. Analüüs ise hoiatab: „automaatsed vahendid" katab iga algoritmi, reegli, räsivõrdluse ja märksõna; see ei tõenda masinõpet ega generatiivset AI-d.

**Loogika-tuletus:** Facebooki 96,7% osaliselt automaatset (fail 284, mai 2026) on kogu andmebaasi kujuga võrreldes erandlik: üldine osaliselt automaatne osa on 9,60% ja domineeriva platvormita 41,66%. Üks platvorm täidab sama silti peaaegu kõigile oma otsustele, teised peaaegu mitte ühtegi — see on tõend, et silt mõõdab platvormi vastavustabelit vähemalt sama palju kui inimese tegelikku lugemist. **Teooria:** kui silt oleks mõõtmine, ei saaks selle jaotus platvormide vahel nii järsk olla ilma, et töökorraldus ise nii järsk oleks; osa järskusest on kindlasti töökorraldus, aga kui suur osa, seda andmebaas ise ei ütle.

## 3. ESMA nimetaja: 34 pakkujat, umbes kolmandik emitendi maksmist

**Fakt (ESMA kiri komisjonile 24.06.2022, algtekst):** tõendite kogumisele (call for evidence, tõendite kogumine) vastas kokku 154 vastajat: 34 ESG reitingu pakkujat, 75 kasutajat ja 47 kaetud üksust. Valdav ärimudel on investori maksmine (investor-pays, investor maksab), aga emitendi maksmine (issuer-pays, emitent maksab) oli oodatust levinum ja seda näitas umbes kolmandik pakkujate vastustest. Pakkujatest 73% pakkus ka muid ESG andmetooteid.

**Parandus failile 284:** „kahel kolmandikul maksab investor" ei ole ESMA loendus. ESMA ütleb: umbes kolmandik pakkujate vastustest näitas emitendi maksmist ja investori maksmine on valdav. Pakkuja võib teha mõlemat ja 73% müüb kõrvale muid tooteid, seega kaks kolmandikku ei tule ühest nimetajast lahutamisega. Nimetaja on 34 vastanud pakkujat, mitte kogu turg; ESMA leidis EL-is aktiivseid pakkujaid 59.

**Loogika-tuletus:** faili 284 järeldus peab vastu ja tugevneb: maksja vahetamine ei lõika huvi, sest sama pakkuja müüb sageli mõlemale poolele ja kõrvaltooteid. Teise tee kolmas aste (teine sissetulek) ei ole ainult emafirma ja indeksi küsimus — juba algandmestik näitab, et pakkuja sissetulek on mitmeharuline ja ükski haru ei ole üksi „maksja".

## 4. Labori null: katses pärast parandust, tootmises mõõtmata

**Fakt (BMC Medical Informatics and Decision Making 2019, algtekst):** esimese kuu katses leiti valenegatiivseid juhtumeid, mille põhjuseks oli instrumendi poolt tuvastamata väike või osaline hüüve (clot, hüüve). Reegleid muudeti ja juuni 2017 katses (14 295 proovi) oli läbimismäär 78,75%, valenegatiivseid null, tundlikkus (sensitivity, tundlikkus) 100% ja spetsiifilisus (specificity, spetsiifilisus) 83,99%. Pärast formaalset rakendamist jälgiti juulist detsembrini 2017 kokku 83 699 proovi ja keskmine läbimismäär oli 78,86% (95% usaldusvahemik 78,25–79,59%); tootmisperioodi valenegatiivsete määra artikli kokkuvõte ei anna.

**Parandus failile 284:** „esialgses katses ühtegi valenegatiivset" on õige, aga järjestus on oluline: null tuli pärast seda, kui viga oli leitud ja reegel parandatud, ja null kehtib katse kohta. Tootmise vaikne rida (78,86%) on mõõdetud, tootmise vale suund ei ole selles artiklis samal real. Labori ausus ei kao: reegel on kirjas enne, viga leiti ja parandati avalikult. Aga aus rida on katse rida, mitte tootmise rida.

**Fakt (PubMed 2025, teine hüübimisuuring):** 159 183 andme pealt läbimismäär 63,3%, tundlikkus 93,0%, spetsiifilisus 65,0% ja valenegatiivseid 0,1% juhtudest, peamiselt osaliste hüüvete tõttu; CBC hüübimishoiatuste lisamine reeglitesse poolitas vead.

**Loogika-tuletus:** vale suund ei ole null, vaid väike ja nimetajaga: 0,1% juhtudest ühes laboris, null 14 295 proovi katses teises. Vaikse rea õige kuju on seega kolm arvu koos: läbimismäär, vale suuna määr ja periood, mille kohta mõlemad kehtivad. Kui perioodid erinevad (katse vs tootmine), on rida poolik ka laboris. Agendikoodi ja iga vaikse kinnituse jaoks: küsi mitte ainult „kui palju läheb vaikselt läbi", vaid „millal vale suunda viimati tootmises mõõdeti".

## 5. CRLite nimetaja: Nightly kontrollid 93%, töölaua katvus 87,8%

**Fakt (Mozilla clubcard-uuring 2025, algtekst):** umbes 93% kõigist Firefox Nightly kasutajate tühistuskontrollidest (revocation checks, tühistuskontrollid) tehakse CRLitega; ülejäänust 5% on sertifikaadid, mida allalaaditud pakend ei kata, ja 2% kasutajad, kes pole pakendit alla laadinud. Andmed on telemeetria (telemetry, telemeetria) ja katsed Nightly kasutajatega, kellel clubcard-CRLite on vaikimisi alates versioonist 134.

**Fakt (SIGCOMM 2026, Mozilla ja akadeemilised autorid):** Firefox töölaua pargi opt-in telemeetria (opt-in telemetry, nõusolekupõhine telemeetria) järgi on CRLite efektiivne tühistuskatvus (effective revocation coverage, efektiivne tühistuskatvus) 87,8% konservatiivse katvusmudeli all, ka suure tühistussündmuse (november 2025 Microsofti juhtum) ajal.

**Parandus failile 284:** 93% nimetaja on Nightly kontrollid, mitte kasutajad, saidid ega kõik Firefoxid. Nightly kasutaja on varajane kasutaja, kes uuendab tihti ja laeb pakendi alla; töölaua pargi katvus on 87,8% ja see on mudeli all arvutatud, mitte otsene loendus. Mõlemad arvud on ausad, aga eri nimetajatega: kontrollide osa varajaste kasutajate juures vs katvus kogu pargis konservatiivse mudeliga.

**Loogika-tuletus:** jäljeta lugemise mõõtmine liigub katvusele, nagu fail 284 ütles, aga katvus ise vajab mudelit ja nimetajat: kelle kontrollid, milline park, kui konservatiivne mudel. Jäljeta süsteemi ausus ei ole jälje puudumine, vaid katvuse arv koos mudeli nimetamisega.

## 6. Tunnistajate käitajad: staging nimetatav, tootmist ei ole, täielikku arvu ei ole

**Fakt (Witness Network, kontrollitud 2026-12-22 otsinguga):** võrk on katseline ja töös (experimental / work-in-progress, katseline / pooleli). Logide loendeid on kolm: testing, staging ja production; production on kirjas „Not available yet" (veel ei ole saadaval). Tunnistaja peab nimetama käitaja nime (operator name, käitaja nimi) ja about-lehe (about page, teabeleht), kus on võti ja käitamise kirjeldus.

**Fakt ühest staging konfiguratsioonist (november 2026):** ühe logide perekonna tunnistajad staging loendist `log-list-100qps-40klogs.1` on viis nimetatud käitajat: Geomys, IPng Networks, Markovian Protocol, Mullvad VPN ja TrustFabric, igaühel avalik võtmeleht. Staging tunnistaja võib oma oleku lähtestada (reset, lähtestamine).

**Tõenäoline (teisene kokkuvõte, seis 21.11.2026):** sõltumatute avalike tunnistajate täielikku arvu ei ole õnnestunud kontrollida; ArmoredWitnessi 15 seadet käitab üks organisatsioon (TrustFabric). Rekor v2 (Tessera) toetab C2SP tunnistamist ja ei avalda kontrollpunkti (checkpoint, kontrollpunkt), kui tunnistajate poliitika ei ole täidetud; tunnistajate värbamine on teekaardil, mitte valmis võrk.

**Loogika-tuletus:** faili 284 küsimus — kas Rekori või Go kontrollsumma andmebaasi tunnistajate käitajad on loendatavad — saab vastuse: stagingus jah, vähemalt viis nimetatud käitajat ühes konfiguratsioonis; tootmises ei, sest tootmisloendit ei ole ja täielikku arvu ei loenda keegi. Ankur valvuriga on seega olemas kavandina ja staginguna, aga tootmise ankruna on ta sama seisus nagu agendikood: reegel on kirjas, võrk ei ole valmis. **Teooria:** tunnistajate arv hakkab kasvama enne käitajate arvu, sest seadme lisamine on odavam kui sõltumatu organisatsiooni värbamine; stagingu viis nime näitavad, et käitajate loendamine on võimalik ainult siis, kui loend nõuab käitaja nime ja teabelehte, nagu Witness Network nõuab.

Sillad: `../ai-kratt-mytoloogia-uuring/` (tunnistaja nime nõue kui lepingu tunnistaja nimi), `../programmeerimiskeeled-uuring/` (CRLite katvusmudel, tunnistajate staging), `../LISP-uuring/`, `../RC-agent-playground/` (vaikse rea kolm arvu agentide kinnituses, sildi vastavustabeli autor) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Parandus (DSA):** „osaliselt automaatne" nõuab definitsiooni järgi inimese sekkumist otsuse juures, aga kirje on platvormi ise teatatud ja üldine jaotus (osaliselt 9,60% kõigist, 41,66% domineeriva platvormita, Facebookil 96,7%) näitab, et silt mõõdab vastavustabelit. Miks oluline: definitsiooni autor on kahekihiline — komisjon kirjutab sildi, platvorm sildi sisu.
2. **Parandus (ESMA):** nimetaja on 34 vastanud pakkujat 59 aktiivsest, umbes kolmandik näitas emitendi maksmist, 73% müüb kõrvaltooteid. Miks oluline: „kaks kolmandikku investor" on tuletus, mitte loendus, ja sissetulek on mitmeharuline juba algandmestikus.
3. **Parandus (labor):** valenegatiivsete null on katse tulemus pärast vea leidmist ja reegli parandust; tootmise 78,86% kõrval vale suunda ei mõõdetud, teises laboris on see 0,1% juhtudest. Miks oluline: vaikne rida vajab kolme arvu — läbimismäär, vale suund ja periood.
4. **Fakt (tunnistajad ja CRLite):** tunnistajate tootmisloendit ei ole, stagingus on vähemalt viis nimetatud käitajat; CRLite 93% on Nightly kontrollid, töölaua katvus 87,8% mudeli all. Miks oluline: ankur ja jäljeta lugemine on mõlemad ausad ainult koos nimetaja ja valmiduse astmega.

## Järgmine järjekord (uuendatud 2026-12-22 13:09 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027; kuus küsimust failis 283 pluss sildi vastavustabeli autor, vaikse rea kolm arvu ja valvurite valmiduse aste failist 285.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus.
3. **Süntees 81** — ankur valvuriga ja selle valmiduse aste, vaikne rida kolme arvuga, definitsiooni kahekihiline autor, teise tee kolm astet, jäljeta lugemise katvusmudel.
4. **Far-out 82** — süntees 81 küsimuste pealt uued nurgad mujalt.

## Allikad (kontrollitud 2026-12-22 browser.search abil)

- Agendikood II lugemisele 16.12.2026, 22.12 istungit ei ole: https://kogulugu.ee/en
- TI-Hüpe uuring käib, tulemused hilis-2026: https://tihupe.ee/en/research-and-reviews/
- DSA osaliselt automaatne definitsioon kokkuvõttena: https://www.technolynx.com/post/moderation-audit-trail-example-what-a-single-per-decision-record/
- DSA koond 43,5 miljardit põhjendust, jaotus 54,50/9,60/35,90: https://d.repec.org/n?u=RePEc:evi:irnote:2026-02&r=eur
- ESMA kiri 24.06.2022, 34 pakkujat, umbes kolmandik emitendi maksmist: https://www.esma.europa.eu/sites/default/files/library/esma80-416-347_letter_on_esg_ratings_call_for_evidence_june_2022.pdf
- Labori automaatvabastus, null katses, 78,86% tootmises: https://link.springer.com/article/10.1186/s12911-019-0848-2
- Hüübimise valenegatiivsed 0,1% 2025: https://pubmed.ncbi.nlm.nih.gov/40019361/
- CRLite 93% Nightly kontrollidest: https://research.mozilla.org/files/2025/04/clubcards_for_the_webpki.pdf
- CRLite katvus 87,8% töölaua pargis: https://users.cs.duke.edu/~bmm/assets/pubs/FoodaLSCLMW26.pdf
- Witness Network production veel ei ole: https://witness-network.org/participate/
- Staging tunnistajate viis käitajat: https://gbvcx268mjhgfv.bhfhyrpykh.workers.dev/StonkyLab/stonky-transparency/blob/main/README.md
- Tunnistajate täielik arv kontrollimata: https://www.witnesses.now/prior-art/transparency-witnesses/
