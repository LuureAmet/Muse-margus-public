# Far-out 84 — neli välja ühes süsteemis: rahvaloendus, plii, krediidiskoor, sepsis ja viis muud, kus vaikeseade, lävi, teavitamise osa ja mõõteriista versioon esinevad koos

**Lühidalt (short first):** süntees 83 (fail 292) otsustas, et vaikeseade, lävi, teavitamise osa ja mõõteriista versioon on neli välja ühe katuse (mõõtmise kuju) all. See käik otsib süsteeme väljaspool AI-d, kus kõik neli esinevad korraga, ja küsib, kas katus peab. **Loogika-tuletus:** katus peab, aga väljad ei ole sõltumatud. Versiooni vahetus liigutab läve tähendust ilma numbrit muutmata (krediidiskoor: sama 500, teine mudel; plii: viies liiter proovis, sama 10 ppb; sepsis: kaks definitsiooni ühe sõna all). Läve liigutamine liigutab teavitamist (Utah alkoholi piir 0,08 kuni 0,05; õhuosakesed 12 kuni 9,0). Vaikeseade otsustab, kelle teavitamine üldse loeb (laenuandja valib skoori mudeli, laenaja ei vali; rahvaloendus algab ise vastamisest). Üheksa nurka allpool, igaüks nelja väljaga lahti võetud. Punktid 1–2 ei liikunud. `kaardid.json` v258: 2 uut kaarti algallikaga, uued väljad `vaikeseade_kiht`, `lave_jooned`, `teavitamise_osa`, `mooteriista_versioon` esimest korda kaartidel, 486 kaarti, värav 406/486, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-22 19:01 EET (faili 292 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-22):** agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine, paragrahv 43¹¹) on II lugemise etapis, 22.12.2026 istungit ei ole, uut liikumist otsing ei näidanud; DigitalTrade4.EU 15 muudatusettepanekut välise arvamusena (1-1/15-1092/3) jäävad faili 291 seisu, algtekst lugemata, tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.

**Fakt (otsing 2026-12-22):** TI-Hüppe (AI Leap, tehisaru hüpe) suure uuringu tulemused on avaldamata; Tartu Ülikool, Stanford ja OpenAI, umbes 100 kooli ja üle 9 000 õpilase, tulemused 2026. aasta lõpus. Õpetajate eneseraport (üle 90% kasutab, 63% muutis õpetamist, umbes 2 tundi nädalas säästu) ei ole õpitulemus.

## 2. Üheksa nurka, igaüks nelja väljaga

### 2.1 Rahvaloendus: neto null peidab bruto ja jaotuse

**Fakt (Census Bureau, 10.03.2022):** USA 2020. aasta rahvaloenduse (2020 Census, 2020. aasta loendus) neto katvusviga oli −0,24% ehk umbes 782 000 inimest, standardveaga 0,25%, seega nullist statistiliselt eristamatu. Jaotus on teine arv: hispaanlased (Hispanic or Latino) alaloetud 4,99% (2010. aastal 1,54%), mustanahalised (Black or African American) 3,30%, reservaatides elavad põliselanikud (American Indian or Alaska Native on reservation) 5,64%. **Tõenäoline (teisene kokkuvõte):** kokku jäi korrektselt loendamata umbes 18,8 miljonit inimest; neto on bruto ja vastassuunaliste vigade vahe.

Neli välja: vaikeseade on ise vastamine (self-response, ise vastamine), küsitleja tuleb alles vaikimise peale — register ja sündmus lähevad lahku seal, kus vaikimine on koondunud. Lävi on elukoha reegel ja kategooria kastid: kes kuhu loetakse ja millise nime alla. Teavitamise osa on katvus ise, rühmiti erinev. Mõõteriista versioon liigub: **Fakt (OMB ja Census Bureau):** 28.03.2024 uuendatud Statistical Policy Directive No. 15 (SPD 15, statistilise poliitika direktiiv 15) toob ühe ühendatud rassi ja etnilisuse küsimuse, seitse võrdset kategooriat ja uue kategooria Middle Eastern or North African (Lähis-Ida või Põhja-Aafrika), rakendamine hiljemalt 28.03.2029, loenduses 2030. aastal. **Loogika-tuletus:** 2030. aasta rühmade arvud ei ole 2020. aasta omadega otse võrreldavad, isegi kui inimesed ei muutu; versioon katkestab trendi nagu NCVS-i küsimustik failis 291.

### 2.2 Plii joogivees: lävi on protsentiil ja proov on versioon

**Fakt (EPA reegel, teisesed kokkuvõtted algtekstist):** pliil ei ole maksimaalset saasteainete taset (Maximum Contaminant Level, maksimaalne saasteaine tase), eesmärk on null ja tegutsemistase (action level, tegutsemistase) rakendub 90. protsentiilile: süsteem ületab taseme, kui rohkem kui üks kümnest kraaniproovist on üle joone. Joon liigub 15 ppb pealt 10 ppb peale 01.11.2027 (Lead and Copper Rule Improvements, plii ja vase reegli parandused, avaldatud 30.10.2024); torude vahetus kümne aastaga sõltumata proovidest. **Tõenäoline (SDWIS andmete teisene analüüs):** 15 893 süsteemist 89,8% viimane 90. protsentiil alla 5 ppb, 2,6% vähemalt 10 ppb, 0,6% üle praeguse 15 ppb.

Neli välja: lävi on kaks joont korraga (eesmärk null, tegutsemine 15 siis 10) ja protsentiil tähendab, et üks kümnest kraanist võib joone ületada ilma ületuseta. Vaikeseade on proovikohad: mõõdetakse seal, kus plii on kõige tõenäolisem, mitte juhuslikult. Mõõteriista versioon: uue reegli järgi võetakse plii toruga kohtades esimese liitri kõrval viies liiter ja arvestusse läheb kõrgem — arv liigub ilma vee muutumiseta. Teavitamise osa on süsteemide aruandlus; **Tõenäoline:** kohtuvaidlus reegli üle oli 22.12.2026 otsuseta. **Loogika-tuletus:** 2027. aasta ületuste kasv ei tõesta vee halvenemist; kolm välja liiguvad korraga ja igaüks vajab oma rida.

### 2.3 Krediidiskoor: sama number, teine mudel, valija ei ole mõõdetav

**Fakt (teisesed kokkuvõtted FHFA ja HUD dokumentidest):** hüpoteeklaenude Classic FICO (klassikaline FICO) on kolm vana versiooni, üks iga büroo kohta (FICO Score 2, 5 ja 4). VantageScore 4.0 avati kõigile Fannie Mae ja Freddie Mac laenuandjatele 09.09.2026; FICO 10T kinnitati 24.11.2026, piloot sihiga detsember 2027, Classic FICO pensionile sihiga september 2028, kuupäevad on sihid. FHA võtab mõlemad uued mudelid alates 01.01.2027 juhtuminumbritest ja läved jäävad samaks: alla 500 ei kõlba, 500–579 piiratud 90% laenu ja väärtuse suhtega. **Tõenäoline:** 37% Desktop Underwriteri 2026. aasta septembri taotlustest sisaldas VantageScore 4.0 skoori.

Neli välja: mõõteriista versioon on siin toode, millel on omanik ja hind. Lävi jääb numbrina samaks, tähendus muutub, sest uued mudelid loevad suundumusandmeid (trended data, suundumusandmed) ja üüri ning kommunaalmakseid. Vaikeseade omanik on laenuandja: tema valib mudeli, laenaja ei vali ja üks mudel peab katma kõik laenajad. Teavitamise osa on see, millised maksed üldse registrisse jõuavad; üür jõuab ainult siis, kui keegi seda teatab. **Loogika-tuletus:** „skoor 620" ilma mudeli versioonita on sama poolik fakt kui AI testi protsent ilma testi versioonita failis 292.

### 2.4 Õhuosakesed PM2.5: joon liikus, siis joon ise läks kohtusse

**Fakt (EPA):** peenosakeste (PM2.5, peenosakesed läbimõõduga kuni 2,5 mikromeetrit) aastane tervisestandard langes 12,0 pealt 9,0 mikrogrammini kuupmeetri kohta 07.02.2024; vastavus on kolme aasta keskmine ehk disainiväärtus (design value, disainiväärtus) iga mõõtejaama juures. Sama reegel muutis õhukvaliteedi indeksit (Air Quality Index, õhukvaliteedi indeks) ja seirevõrku. EPA hinnangul üle 99% maakondadest täidaks uue joone 2032. aasta prognoosiga ja 52 maakonda ei täidaks. **Tõenäoline (teisene):** EPA palus 24.11.2025 kohtul oma reegli tühistada; kohus keeldus ja jättis reegli jõusse, otsuse kuupäev ja algtekst kontrollkäiku 92.

Neli välja: lävi on joon pluss keskmistamise periood. Vaikeseade on jaama asukoht: mõõdetakse seal, kus jaam seisab, ja jaamade lisamine koormatud kogukondadesse muudab kaarti ilma õhu muutumiseta. Teavitamise osa on maakondade määramine (designation, määramine) tähtajaga 06.02.2026. Versioon on standardi enda aastakäik koos indeksi skaalaga. **Loogika-tuletus:** siin on läve omanik vaidluses iseendaga; atlase väli „läve panija" vajab kuupäeva, sest panija vahetus ilma joone liikumiseta.

### 2.5 PHQ-9: lävi valiti meeldejäävaks ja levimus teeb ülejäänu

**Fakt (Kroenke, Spitzer ja Williams 2001, PubMed):** Patient Health Questionnaire-9 (PHQ-9, patsiendi terviseküsimustik-9) skoor vähemalt 10 andis raske depressiooni korral tundlikkuse 88% ja spetsiifilisuse 88%, kriteerium 580 inimese vaimse tervise spetsialisti intervjuu, valim 6 000 esmatasandi patsienti. Astmed 5, 10, 15 ja 20 on kerged kuni rasked. **Tõenäoline (teisene kokkuvõte algartiklist):** autorid valisid astmed osalt sellepärast, et neid on kerge meelde jätta; levimus intervjueeritud valimis oli 7%.

Neli välja: lävi on neli joont ühe dokumendi sees nagu vererõhul failis 290. Vaikeseade on sõelumine: kas küsimustik antakse kõigile või ainult kahtluse korral, muudab registrit rohkem kui joone nihutamine ühe punkti võrra. Teavitamise osa on eneseraport kahe nädala kohta. Versioon on PHQ-2 väravana enne PHQ-9-t ja DSM kriteeriumite aastakäik küsimuste taga. **Loogika-tuletus:** sama 88/88 annab erineva valepositiivsete osa iga levimuse juures; lävi ilma levimuseta on poolik, nagu detektori arv ilma baasmäärata.

### 2.6 Sepsis: kaks definitsiooni ühe sõna all, nagu AI-l

**Fakt (teisesed kokkuvõtted, algallikad kontrollkäiku 92):** Sepsis-3 (2016) defineerib sepsise eluohtliku elundikahjustusena, SOFA skoori tõus vähemalt 2 punkti; qSOFA vähemalt 2 on riskimärk, mitte sõelumine üksinda, tundlikkus erakorralise meditsiini valimites 30–55% ja 2021. aasta juhend soovitab seda üksinda mitte kasutada. CMS-i SEP-1 mõõdik (alates oktoobrist 2015) kasutab vanemat raami: kahtlustatav infektsioon pluss vähemalt kaks SIRS kriteeriumi, 3 tunni ja 6 tunni pakett, kõik-või-mitte-midagi aruandlus avalikult. **Tõenäoline:** SEP-1 kriteeriumid võivad anda 20–30% rohkem juhtumeid kui Sepsis-3, umbes 340 000 haiglaravi aastas, teisese allika arv.

Neli välja: versioon on siin kaks kehtivat definitsiooni korraga, kliiniline ja aruandluslik, ja sõna on üks. Lävi on mitu joont: SOFA 2, laktaat üle 2, keskmine arteriaalne rõhk vähemalt 65, aeg 3 ja 6 tundi. Vaikeseade on haigla hoiatussüsteem: milline reegel vaikimisi käivitub, see loendab. Teavitamise osa on SEP-1 esitamine ja selle kõik-või-mitte-midagi kuju. **Loogika-tuletus:** see on atlase definitsioonide sõda väljaspool AI-d: kes defineerib, see loendab, ja kaks loendust elavad kõrvuti ilma kokku leppimata.

### 2.7 Kehamassiindeks: mõõdetud ja teatatud on kaks eri riiki

**Fakt (NCHS, PubMed):** NHANES mõõtis pikkuse ja kaalu; rasvumine (body mass index, kehamassiindeks vähemalt 30) oli augustist 2021 augustini 2023 täiskasvanutel 40,3%, raske rasvumine (vähemalt 40) 9,4%. **Tõenäoline (teisene arvutus CDC avaldatud arvudest):** BRFSS eneseraport samade aastate kohta keskmiselt 33,1%, vahe 7,2 protsendipunkti; perioodide kaupa 7,2 kuni 11,0 punkti, vanuserühmad erinevad veidi (20+ vs 18+).

Neli välja: teavitamise osa on siin eneserapordi suund: pikkus kasvab ja kaal kahaneb paberil. Vaikeseade on odavam mõõteriist: osariikide kaart tehakse telefoniküsitlusest, sest mõõtmine ei ulatu osariikideni. Lävi on 25, 30 ja 40. Versioon on kehamassiindeks vs vööümbermõõt: kõhurasvumine tõusis samas andmestikus kiiremini. **Loogika-tuletus:** kaart ja riigi arv on eri mõõteriistade tooted; kõrvuti panemine ilma versiooniväljata teeb vahe, mis näeb välja nagu geograafia, aga on meetod.

### 2.8 Utah alkoholi piir: läve liigutamine liigutas käitumist, mitte ainult silti

**Fakt (NHTSA hindamine 2022):** Utah langetas joobes juhtimise piiri (blood alcohol concentration, vere alkoholisisaldus) 0,08 pealt 0,05 grammini detsiliitri kohta, jõustus 30.12.2018, ainus osariik. Surmaga õnnetuste määr langes 2016. aastalt 2019. aastale 19,8% ja surmade määr 18,3%, arvestades läbisõitu; ülejäänud USA-s 5,6% ja 5,9%. **Fakt (2026. aasta uuring, PMC):** kuue naaberosariigiga võrreldes olid Utah langused suuremad kõigil piiridel (vähemalt 0,01, 0,05, 0,08 ja 0,15), hinnangud −0,67 kuni −1,17.

Neli välja: lävi liikus ja tagajärg liikus kaasa ka vana joone kohal, seega lävi ei ole ainult silt. Vaikeseade on per se reegel (per se, iseenesest): number üksi on rikkumine, joobe tõestamist ei nõuta. Teavitamise osa on testimise osa surmaga õnnetustes, sellel käigul mõõtmata ja ausalt kirjas. Versioon on võrdlusaasta valik: 2016 on viimane täisaasta enne seaduse vastuvõtmist, 2019 esimene jõustumise aasta; aasta valik on mõõteriista osa. **Loogika-tuletus:** vererõhu näites failis 290 liikus silt rohkem kui tegu; siin liikus tegu rohkem kui silt. Kumb suund, on mõõtmise küsimus, mitte eeldus.

### 2.9 Hinnaindeks: versioon on 0,25 punkti aastas ja vaikeseade on seadus

**Fakt (BLS tööpaber 2025 ja CBO):** aheldatud indeks (Chained CPI-U, aheldatud tarbijahinnaindeks) kasvab traditsioonilisest umbes 0,25 protsendipunkti aastas aeglasemalt, sest see arvestab asendamist (substitution, asendamine): inimesed ostavad vähem kallinenut ja rohkem odavamat. Erinevus on asendusnihke mõõt. CBO on korduvalt arvutanud, mida teeks aheldatud indeksi kasutamine hüvitiste ja maksusüsteemi indekseerimisel.

Neli välja: versioon on valem ja kaalude viiteperiood. Vaikeseade on see, milline indeks seadusesse on kirjutatud: vaikimisi kehtib see, mida keegi ei muuda, ja 0,25 punkti aastas kuhjub pensioni ja maksusulgude peale. Lävi on siin nõrgim väli: indeksil endal joont ei ole, joon tekib alles kasutuses (hüvitise tõus, sulu piir). Teavitamise osa on hinnakogumine: umbes kümme näidet kauba ja piirkonna kohta, väikese valimi nihe on osa erinevusest. **Loogika-tuletus:** see on üheksa nurga ainus süsteem, kus üks väli peaaegu puudub; katus ei nõua kõiki nelja igal kaardil, nagu fail 292 juba ütles, aga puudumine tuleb kirja panna, mitte vaikida.

## 3. Kas katus peab

**Loogika-tuletus (üheksa nurga pealt):** katus peab ja saab ühe täpsustuse. Neli välja on eraldi omanike, kiiruste ja parandustega, nagu fail 292 otsustas, aga nad ei liigu sõltumatult: versiooni vahetus muudab läve tähendust (krediit 500, plii viies liiter, sepsis kaks definitsiooni), läve liigutamine muudab teavitamist ja käitumist (Utah, PM2.5 määramised), vaikeseade valib, kelle teavitamine loeb (laenuandja mudelivalik, loenduse ise vastamine, osariigi kaardi telefon). Kaardi küsimus saab viienda rea: millist teist välja selle välja liigutamine kaasa liigutab. Skeem jääb nelja väljaga pluss jaotus ja periood; koosliikumine on kontrollküsimus, mitte viies väli, kuni mõni kaart seda masinloetavalt vajab.

**Teooria:** süsteemid, kus versioonil on omanik ja hind (krediidiskoor), uuendavad versiooni aeglasemalt ja valikulisemalt kui süsteemid, kus versioon on avalik dokument (SPD 15, Sepsis-3). Omanikuga versioon jääb kauem vanaks ja valija ei ole mõõdetav. AI mudelite versioonid on omanikuga; atlase versiooniväli peab seepärast kandma ka omanikku, mitte ainult numbrit.

Sillad: `../ai-kratt-mytoloogia-uuring/` (nime ja definitsiooni omanik), `../programmeerimiskeeled-uuring/` (versioon omanikuga ja ilma), `../LISP-uuring/`, `../RC-agent-playground/` (neli välja agentide kinnituse juures) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Fakt (Census Bureau):** rahvaloenduse neto −0,24% on nullist eristamatu, aga jaotus on −4,99% kuni −5,64% rühmiti ja bruto umbes 18,8 miljonit valesti loetut. Miks oluline: neto on kõige nõrgem arv; jaotus ja bruto on kohustuslikud, nagu fail 289 nõudis.
2. **Fakt (teisesed FHFA/HUD dokumendid):** krediidiskoori läved jäävad numbrina samaks, mudel vahetub ja valija on laenuandja, mitte laenaja. Miks oluline: sama number teise mudeliga on teine fakt; AI testi protsent ilma versioonita on sama viga.
3. **Fakt (NHTSA):** Utah piiri langetamine 0,08 pealt 0,05 peale langetas surmaga õnnetuste määra 19,8%, ka vana joone kohal. Miks oluline: lävi võib liigutada tegu rohkem kui silti; suund tuleb mõõta, mitte eeldada.
4. **Loogika-tuletus:** neli välja liiguvad koos: versioon muudab läve tähendust, lävi muudab teavitamist, vaikeseade valib, kelle teavitamine loeb. Miks oluline: iga kaardi juurde kuulub küsimus, millist teist välja liigutamine kaasa liigutab.

## Järgmine järjekord (uuendatud 2026-12-22 19:01 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise ja DigitalTrade4.EU 15 ettepanekut (1-1/15-1092/3); tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027; viis kontrollküsimust failist 289, neli mõõtmise küsimust failist 292, koosliikumise küsimus failist 293.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; avaldamisel neli välja failist 292 ja koosliikumine failist 293, kõrvalkiht liigtuginemine 60,6%.
3. **Kontrollkäik 92** — far-out 84 nõrgad arvud algallikast: PM2.5 kohtuotsuse kuupäev ja algtekst, sepsise 20–30% ja qSOFA 30–55%, krediidi 37% ja FHFA algtekst, plii SDWIS analüüs ja kohtuvaidlus, kehamassiindeksi vahe arvutus.
4. **Süntees 84** — koosliikumine: kas viies rida jääb küsimuseks või saab väljaks, versiooni omanik.

## Allikad (kontrollitud 2026-12-22 browser.search abil)

- Agendikood 1092 SE II lugemisele, 22.12 istungit ei ole: https://kogulugu.ee/en
- TI-Hüpe üle 9 000 õpilase, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Rahvaloenduse neto −0,24% ja jaotus, Census Bureau 10.03.2022: https://www.census.gov/newsroom/press-releases/2022/2020-census-estimates-of-undercount-and-overcount.html
- SPD 15 uuendus 28.03.2024, ühendatud küsimus ja MENA kategooria: https://www.census.gov/about/our-research/race-ethnicity/standards-updates.html
- Plii tegutsemistase 15 kuni 10 ppb, 01.11.2027, viies liiter: https://hardwaterindex.com/blog/lead-in-tap-water-by-state/
- Krediidiskoori mudelid, FHFA ajakava ja FHA 01.01.2027: https://www.housingwire.com/articles/fhfa-fico-10t-classic-fico-sunset-2028/
- PM2.5 standard 9,0, EPA 07.02.2024: https://www.epa.gov/pm-pollution/final-reconsideration-national-ambient-air-quality-standards-particulate-matter-pm
- PHQ-9 lävi 10, tundlikkus ja spetsiifilisus 88%, Kroenke jt 2001: https://pubmed.ncbi.nlm.nih.gov:443/11556941/
- Sepsis-3, qSOFA ja SEP-1 raamid: https://globalrph.com/2025/10/sepsis-3-vs-cms-core-measures-which-definition-should-you-use/
- Rasvumine mõõdetuna 40,3%, NHANES august 2021 kuni august 2023: https://pubmed.ncbi.nlm.nih.gov/39808758/
- Utah 0,05 piir, surmaga õnnetuste määr −19,8%, NHTSA: https://www.nhtsa.gov/book/countermeasures-that-work/alcohol-impaired-driving/countermeasures/legislation-and-licensing-7
- Aheldatud indeks umbes 0,25 punkti aastas aeglasem, BLS: https://www.bls.gov/osmr/research-papers/2025/pdf/ec250020.pdf
