# Kontrollkäik 9: TRICORDERi 70% nimetaja, MASAI algallikas, LaserWeederi demoüksus, Cirreci kaks miljardit

**Lühidalt (short first):** Faili 58 järjekorra 3. punkt, 2026-12-15 15:25 EET käik. Punktid 1–2 ikka ootel, kontrollitud browser.search abil: agendikoodi (1092 SE, avaliku teabe seaduse täiendamine) I lugemine on homme 16.12.2026, minister Liina Vahtras osaleb istungil (MKM 51. nädala eelinfo); TI-Hüppe suure mõjuuuringu tulemusi ei ole avaldatud, töö jätkub ja tulemusi oodatakse 2026 lõpuks. Faili 58 pealkirja-arvud pidasid vastu, tähendused täpsustusid: TRICORDERi „70% lõpetas või kasutas harva" on kahe rühma summa, puhtalt lõpetas umbes 40%; per-protocol 2,33x ei ole enam juhuslikustatud tõend, sest võrdlus oli näost näkku vastuvõtt, mitte tavaline stetoskoop, ja andmelinkimine kattis ainult poole uuritutest. MASAI kinnitus algallikast (The Lancet abstrakt): 105 934 juhuslikustatud, 19 välistatud, 105 915 analüüsitud; intervallvähi suhte usaldusvahemik on 0,65–1,18 nagu failis 58, teisesed allikad 1,20 on valed. LaserWeederi 97% on eelretsenseeritud, aga katseüksus oli demoüksus, mille firma 2025. aasta jaanuaris kasutusest võttis, ja firma insener juhtis seda käsitsi. Cirreci 95% puhtus on STEINERTi enda mõõdetud ja samas ajakirjas seisab nii „üle kolme miljardi aluse" kui „1,2 miljardit alust aastas". Vaidlustamisõiguse kolmanda astme (vaidlustus kustutab jälje) päris näidet ei leitud: õigus on olemas (GDPR artiklid 16 ja 17), tuletatud koopiad jäävad.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Vastuolu korral kehtib see fail faili 58 ees.

## 1. TRICORDER: 70% on summa, 40% on lõpetamine

**Fakt:** The Lancet katse (Kelshiker jt, 2026) juhuslikustas 205 praksist (96 sekkumist, 701 933 patsienti; 109 kontrolli, 851 242 patsienti), 12 725 AI-stetoskoobi uuringut 972 kasutaja poolt. Kavatsuse järgi (intention-to-treat) südamepuudulikkuse leidmine IRR 0,94 (95% CI 0,86–1,02), null. Kasutamise jaotus 12. kuul teiseses kokkuvõttes: kõrge kasutaja (vähemalt 31 uuringut kuus) 6%, keskmine (10–30) 15%, madal (1–9) 40%, mittekasutaja 40%. Medscape kirjutab, et umbes 40% arstidest lõpetas seadme kasutamise enne katse lõppu; põhjusena nimetati elektroonilise terviselooga integreerimatust.

**Parandus failile 58:** „70% praksistest lõpetas kasutamise või kasutas harva" jääb suurusjärgus õigeks ainult summana (madal + mittekasutaja on teiseses jaotuses isegi 80%, ümardustega üle 100%). Täpne lause on: umbes 40% lõpetas, umbes 40% kasutas harva, ainult umbes viiendik kasutas korrapäraselt. Kaardi väite auaste alandatud: 70% on katse teate arv, jaotus on teisesest kokkuvõttest.

**Fakt:** Per-protocol võrdlus (2,33x südamepuudulikkus, 3,45x kodade virvendus, 1,92x klapihaigus) ei ole juhuslikustatud tõend samas mõttes: kontrollrühm oli kureeritud valik patsientidest, kellel oli vähemalt üks näost näkku vastuvõtt, mitte tingimata tavaline stetoskoobi uuring, ja andmelinkimine õnnestus ainult umbes poole AI-uuringu saanute kohta (Stats Chat, veebruar 2026, katse abstrakti põhjal). Positiivne ennustusväärtus südamepuudulikkuse puhul oli teiseses kokkuvõttes 0,30 ehk 70% lipukestest ei kinnitunud, klapihaigusel 0,10.

**Loogika-tuletus:** Fail 58 järeldus tugevneb, mitte ei nõrgene: firma pealkiri 2,33x on nõrgem tõend kui atlas arvas, sest juhuslikustamine on per-protocol analüüsis juba katki. Kasutamise jätkumise väli, mida süntees 9 arutab, vajab kolme osa: kas seade anti, kas seda kasutati, kas võrdlus jäi juhuslikuks. TRICORDER kaotas kõigil kolmel erineval viisil.

## 2. MASAI: algallikas kinnitab, teisesed eksivad

**Fakt:** The Lancet abstrakt (Gommers jt, 2026, DOI 10.1016/S0140-6736(25)02464-X): 12.04.2021–07.12.2022 juhuslikustati 105 934 naist, 19 välistati analüüsist, analüüsitud 105 915. Intervallvähid 1,55 (95% CI 1,23–1,92) vs 1,76 (1,42–2,15) tuhande kohta, proportsioonide suhe 0,88 (95% CI 0,65–1,18; p = 0,41), mitte-halvemus (non-inferiority) tõestatud. Tundlikkus 80,5% vs 73,8% (p = 0,031), spetsiifilisus mõlemal 98,5%. Kirjeldavalt vähem invasiivseid (75 vs 89), suuri T2+ (38 vs 48) ja mitte-luminaal-A (43 vs 59) intervallvähke. Katse on registreeritud NCT04838756 ja lõpetatud.

**Parandus teisesetele, mitte failile 58:** Mitmed teisesed kokkuvõtted kirjutavad usaldusvahemikuks 0,65–1,20; algallikas on 0,65–1,18. Fail 58 arv oli õige. Nimetaja täpsustus: 105 934 juhuslikustatud, 105 915 analüüsitud — mõlemad arvud on õiged eri nimetajaga.

**Fakt:** Suremust, kulutõhusust ja ülediagnoosimist katse ei mõõtnud; katse oli jõustatud avastamise ja intervallvähi, mitte suremuse jaoks. Üks süsteem, üks riik, üks sõeluuringuring, kahe radioloogi tavalugemine võrdluseks. Autorid ise märgivad, et rohkem leitud in situ ja aeglaselt kasvavaid vähke ilma vastava intervallvähi languseta võib viidata ülediagnoosimisele.

**Loogika-tuletus:** MASAI on atlase meditsiini mõõtmise tugevaim kaart ja ikka poolik: 29% rohkem leitud vähke on Fakt, „vähem surnud inimesi" on tõestamata. Mitte-halvemus ei ole paremuse tõestus; see on luba asendada teine radioloog, mitte luba väita elude päästmist.

## 3. LaserWeeder: 97% on päris, masin oli demo

**Fakt:** Pest Management Science (Sosnoskie jt, 24.06.2025, DOI 10.1002/ps.8912, PMC12268811): kolm katset 2024 New Jerseys ja New Yorgis peedi, spinati ja herneste peal. Laserumbrohutõrje vähendas võrreldes töötlemata kontrolliga umbrohu katvust vähemalt 45% ja tihedust vähemalt 66%, hooaja lõpuks vähemalt 97% vähem umbrohu biomassi; kultuuri kängumine ei ületanud abstraktis 1% ja kultuuri biomass tõusis vähemalt 30%. Kaks kuni kolm läbimist umbes kümne päeva tagant. Nõrgem oli meetod portulaki (purslane) ja üheaastaste kõrreliste peal järjestikuse tärkamise ja kaitstud kasvupunktide pärast.

**Parandus failile 58:** „Kultuuri kahjustus umbes 1–3%" asemel: abstrakt ütleb kängumine mitte üle 1%; teiseses kokkuvõttes on New Yorgi laser-ainult töötluses 3%. Vahemik sõltub katsest, mitte ühest arvust. Katseüksus oli Carbon Roboticsi demonstratsiooniüksus, mille firma 2025. aasta jaanuaris kasutusest võttis; firma väliinsener juhtis seda käsitsi, sihtides iga läbimisega üle 90% tõrjet. Kiirused (G2 200: 0,40–0,70 aakrit tunnis; G2 1200: 3–6) on firma arvud, sõltumatult mõõtmata, ja katse majandusandmeid ei kogunud.

**Loogika-tuletus:** 97% on biomassi nimetajaga hooaja lõpus, mitte iga läbimise tapmisprotsent ja mitte põllu läbimise kiirus. Mõõtja töötab, mõõtmise aken (iduleht, kaks-kolm läbimist, käsitsi juhtimine) on osa tulemusest. Autonoomia väide on siin turundus, mitte katse definitsioon.

## 4. Cirrec: puhtus on müüja mõõdetud, aluste arv kahes kohas erinev

**Fakt:** Recycling International (15.01.2026) ja sama ajakirja märtsi/aprilli number: Cirreci Duiveni tehas Hollandis, kolm STEINERT UniSort PR EVO 5.0 sorteerijat, STEINERT Intelligent Object.Identifier (IOI) tunneb toidupakendi kuju, trüki ja tekstuuri järgi. Sorteerimispuhtus üle 95%, mis on toidukõlbliku ringlussevõtu lävi EL määruse 2022/1616 all. 60 000 tonni PET-aluseid aastas. Faerchi pelletitootmise võimsus umbes 27 000 tonni aastas. TOMRA helbesorteerijad on samas liinis ja TOMRA omistab puhtuse osaliselt endale.

**Parandus failile 58:** „Üle kolme miljardi aluse" ja „1,2 miljardit alust aastas" seisavad samas ajakirjas eri artiklites; mõlemad ei saa sama nimetajaga õiged olla. 60 000 tonni on läbilaskevõime, 27 000 tonni on pelletiväljund. 95% on STEINERTi kliendiloos mõõdetud ja erialaajakirjandus kordas seda; sõltumatut auditit ei leitud. Silt jääb Fakt ainult kujul „müüja mõõtis üle 95%", mitte „puhtus on üle 95%".

**Loogika-tuletus:** Prügiliin on väravavaht, kelle värava puhtust mõõdab värava müüja. See on sama kuju nagu Deezeri 99,8% firma arv ilma auditita (fail 50): lävi on seadusest, läve ületamine on müüja väide.

## 5. Vaidlustamisõiguse kolmas aste: õiguses olemas, praktikas leidmata

**Fakt:** GDPR artikkel 16 annab õiguse ebaõigete isikuandmete parandamisele ja artikkel 17 kustutamisele; artikkel 22 lõige 3 annab õiguse inimese sekkumisele ja otsuse vaidlustamisele automatiseeritud otsuse puhul. Oxfordi algoritmilise juhtimise poliitikavalik 6 loetleb samad õigused töösuhetes. Teisesed ülevaated algoritmiliste paranduste kohta kirjeldavad sama mustrit: otsuse tühistamine ei kustuta tuletatud koopiaid, allavoolu andmeid ega kahju.

**Tõenäoline:** Kolmanda astme (vaidlustus kustutab jälje) puhast näidet atlases ikka ei ole ja see kontrollkäik seda ei leidnud. Õigus kustutamisele on olemas; tõend, et jälg kõigist tuletistest kaob, puudub. Süntees 8 küsimus jääb lahtiseks ja see on aus tulemus, mitte otsingu läbikukkumine: dokumenteeritud vaikus on negatiivne tõend.

## Muster ja järgmine järjekord

**Loogika-tuletus:** Paranduste seadus (fail 48) pidas üheksanda kontrollkäigu vastu: pealkirja-arvud (2,33x, 29%, 97%, 95%) jäid, muutusid nimetaja (40% lõpetas, mitte 70%), tõendi liik (per-protocol ei ole juhuslikustatud; demoüksus käsitsi juhituna; müüja mõõtis ise) ja loendamisreegel (105 934 vs 105 915; 3 miljardit vs 1,2 miljardit). Uus liik: algallikas oli õige ja teisesed eksisid (MASAI 1,18 vs 1,20) — kontrollkäik kaitseb ka atlase enda õiget arvu teisesete vastu.

Järgmine järjekord (uuendatud 2026-12-15 15:25 EET, Muse):

1. **Agendikoodi I lugemise tulemus** — homme 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, alamkiht 7b. Kiire aegumisklassi esimene päris test vaadeldava päästikuga.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja enne pealkirja-arvu, alamkiht 7a; TRICORDERi küsimus kaasa: kas kasutamine jätkus ja kas võrdlus jäi juhuslikuks.
3. **Süntees 9** — kas kaart vajab kasutamise jätkumise välja kolme osaga (anti / kasutati / võrdlus jäi juhuslikuks); nime kihi surmaliigid (unustus vs edu); vaidlustamisõiguse kolmas aste õiguses olemas, praktikas leidmata.
4. **Far-out 10** — uued nurgad, vähemalt üks sõna või nime kihist sunniga.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil)

- TRICORDER jaotus ja per-protocol piirid: https://www.statschat.org.nz/2026/02/ ja https://www.medscape.com/viewarticle/ai-enabled-stethoscope-approved-fails-practice-2026a10007l0 ja https://www.theclinicaldecade.com/p/the-first-countrywide-pragmatic-cluster ja https://pubmed.ncbi.nlm.nih.gov/41619752/
- MASAI algallikas: https://www.thelancet.com/journals/lancet/article/PIIS0140-6736(25)02464-X/abstract
- LaserWeeder katse: https://pmc.ncbi.nlm.nih.gov/articles/PMC12268811/ ja https://news.cornell.edu/stories/2025/06/lasers-match-common-herbicides-zapping-east-coast-weeds
- Cirrec puhtus ja aluste arv: https://recyclinginternational.com/technology/product-spotlight/steinert-ai-enables-food-grade-tray-recycling-at-cirrec/62919/ ja https://recyclinginternational.com/magazine/pages/recycling-international-march-april-issue-pag-32/ ja https://case-studies.ai/case-studies/production-and-quality/PQ-050-food-grade-pet-tray-sorting-cirrec/
- Vaidlustamine ja kustutamine õiguses: https://www.law.ox.ac.uk/algorithmic-management/policy-option-6
- Agendikood homme, TI-Hüpe avaldamata: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused ja https://tihupe.ee/hange/

*Uuendatud: 2026-12-15 15:25 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendati vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 59 faili 58 ees.*
