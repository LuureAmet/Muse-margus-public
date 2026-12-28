# Far-out 21: originaali tee, mutatsioonide arv ja omaniku olek kohe iga nurga juures

**Lühidalt (short first):** Faili 96 järjekorra 3. punkt, 2026-12-16 19:17 EET käik. Punkt 1 (agendikoodi 1092 SE I lugemise tulemus) ei ole ikka avaldatud: browser.search leidis päevakorra punkti 26, eelinfo ja istungi kell 14:00, stenogrammi ega hääletustulemust mitte. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: üle 9 000 õpilase, umbes 100 kooli, esimesed tulemused 2026 lõpuks. Far-out 21 toob kaheksa uut nurka sünteesi 20 reegliga algusest peale: iga nurga juures on kohe mõõtja huvi koos võrdlusega, sildi või arvu tee originaalini, mutatsioonide arv ja omaniku olek. Tulemus: ükski nurk ei nõudnud uut välja ega kihti — skeem peab jälle vastu —, aga kaks nurka näitavad uut väärtust vana välja sees: originaal võib olla elav mõõtja (jõe veetase, liustiku serv), mille vastu mudel kaotab lühikesel horisondil ja võidab pikal; ja eesmärk ise võib olla valik, mille muutmine kaotab kallaku ilma mudelit muutmata (maksuaudit).

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Üleujutuse ennustus: originaal on elav veemõõtja ja ta võidab lühikesel horisondil

**Fakt:** WMO ja Google'i kolmeaastases piloodis kontrolliti Google'i üleujutusmudelit 279 jõeveemõõtja mõõdetud voolu vastu Tšehhis, Nigeerias, Uruguays ja Vietnamis, aastatel ja jõelõikudel, mis olid treeningust välja jäetud. Riiklike andmete lisamine tõstis mediaanoskuse Kling-Gupta Efficiency (KGE, inglise: Kling-Gupta tõhusus, 1,0 on täpne kokkulangevus) järgi 0,57-lt 0,73-le; teisel mõõdul (NSE) 0,51-lt 0,64-le. Sama jõe teiste mõõtjate andmed taastasid mõõtmata punktides 72–89 protsenti oskuse lõhest. Tšehhi enda operatiivmudel, mis loeb elavaid veetasemeid, võitis Google'i mudelit 0–1 päeva horisondil, oli sarnane või veidi ees kuni 6. päevani ja võrdne 7. päeval. Ametlikud hoiatused jäävad riiklikele ametitele.

**Huvi koos võrdlusega:** Google võidab suure arvu (0,73) ja 150 riigi katvuse pealt; võrdlus on aga riiklik mudel elava originaaliga, ja seal Google lühikesel horisondil kaotab. WMO võidab selle pealt, et võrdlus üldse toimus tema reeglitega. **Originaali tee:** olemas ja elav — veemõõtja on originaal, mudel on silt selle kõrval; AB 723 mõõdupuu (fail 96) on siin täidetud füüsikaga, mitte seadusega. **Mutatsioonid:** „viis päeva" (Nature'i uuring, võrdlus sama päeva GloFAS-iga) ja „seitse päeva" (uus mudel vana mudeli vastu, 3 079 vesikonda) on kaks eri võrdlust, mitte üks arv; pealkirjas saavad neist mutatsioonid, kui võrdlus maha kukub. **Omaniku olek:** Google avaldab arvud enda blogis, WMO raport (WMO-No. 1410, detsember 2026) on olemas, aga selle täistekst ei olnud selles käigus loetav — silt seega Fakt piloodi olemasolu ja suuna kohta, Tõenäoline riikide kaupa jaotuse kohta.

**Loogika-tuletus:** See on atlase esimene nurk, kus originaal ei ole dokument, vaid jätkuv mõõtmine. Silt ilma originaalita on poolik (fail 96); siin on vastupidi: originaal ilma mudelita on täielik, aga aeglane ja hõre. Mudeli väärtus on originaali puudumise kohtades (mõõtmata jõelõigud) ja pikal horisondil. Agendikoodi küsimus sama kujuga: kas kood on silt elava toimingu kõrval, mida kodanik näeb, või silt toimingu asemel, mida keegi ei näe — stenogrammis otsitav koht.

## 2. Liustiku serv: klassifikatsiooni 97 protsenti ja serva viga 221 meetrit on eri arvud

**Fakt:** Liustiku calving front (inglise: murdumisserv) piiritlemise võrdlusuuringus SAR-piltidel (2026) eksisid süvaõppe süsteemid kuni 221 meetrit, inimese märkijad ainult 38 meetrit. Samal ajal annavad lume ja liustiku tüübi klassifikatsiooni uuringud 97,47 protsenti täpsust (seitse tüüpi, Himaalaja, võrdlus juhumets 95,74 ja SVM 88,79) ning ülevaade leiab süvaõppe osakaaluks 56 protsenti hiljutistest liustikukaardistuse uuringutest.

**Huvi koos võrdlusega:** Klassifikatsiooni tegija võidab suure protsendi pealt; serva võrdlus on inimese käsi ja seal mudel kaotab peaaegu kuus korda. Mõlemad on „liustiku AI täpsus" pealkirjas. **Originaali tee:** serva puhul on originaal inimese märgitud joon; klassifikatsiooni puhul on originaal välitöö silt, mida uues piirkonnas ei ole. **Mutatsioonid:** 97,47 / 97,20 / 98,07 / 96,70 on eri uuringute arvud eri ülesannetel; üks „liustiku AI on 97 protsenti täpne" lause on mutatsioonide kokkuvarisemine üheks. **Omaniku olek:** omanikud on uurijad, arvud on artiklites, keegi ei eita; aga keegi ei oma ka pealkirja üldistust.

**Loogika-tuletus:** See on lesta nurga (fail 94: täpsus 97,34 protsenti, lokaliseerimine IoU 0,160) sama kuju suuremas mastaabis: õige klass ja õige koht on eri astmed. Merepinna tõusu ennustuses maksab vea hind mitte klass, vaid serva koht — hinna maksja on ranniku planeerija, mitte mudeli tegija.

## 3. Foorid: simulatsiooni 19 protsenti ja müüja 32 protsenti ei ole sama linn

**Fakt:** Toronto Sheppard Avenue 12 ristmiku simulatsioonis vähendas tugevdusõppega juhtimine sõidukite koguaega umbes 19 protsenti linna signaaliplaani vastu (umbes 2 303 tundi vs 1 878 tundi), järjekorra aeg 1 171 vs 901 tundi. Charlotte'i simulatsioonis vähendas busside eelistamine busside keskmist hilinemist 51,67 protsenti ja sõiduajega 21,78 protsenti, aga autode hilinemist ainult 9,00 protsenti ja sõiduajega 3,56 protsenti. Valencia juhtumiuuring müüja enda lehel väidab 32 protsenti lühemat sõiduajega, 28 protsenti vähem ristmikuõnnetusi ja 41 protsenti suuremat voogu tipptunnil, ilma nimetaja ja võrdlusaluse kirjelduseta.

**Huvi koos võrdlusega:** Simulatsiooni tegija võidab võrdluse pealt linna plaaniga, aga võrdlus toimub tema enda maailmas, kus juhid käituvad nagu mudel eeldab. Busside arv võidab autode arvu kõrval seismise pealt ja vastupidi — viies huviliik (fail 96) ühe ristmiku sees. Valencia müüja võidab suure arvu pealt ilma võrdluseta. **Originaali tee:** simulatsioonil originaali ei ole, on eeldus; linna tänav on originaal, kuhu arv ei ole veel jõudnud. **Mutatsioonid:** 19 / 21,78 / 32 / 34,5 protsenti on eri linnade, eri sõidukite ja eri maailmade (simulatsioon vs väidetav tänav) arvud. **Omaniku olek:** Toronto ja Charlotte'i arvud omanik on uuring, Valencia arvu omanik on müüja ja ta ei ütle nimetajat — silt Tõenäoline.

**Loogika-tuletus:** Foor on väravavaht (failid 49, 51), kelle vaidlustamisõigus on null: juht ei saa rohelise tule aega vaidlustada. Seega on simulatsiooni ja tänava vahe ainus kontroll ja see kontroll on kallis, sest tänavat ei saa tagasi kerida. Kaart vajab välja „maailm": simulatsioon või tänav, sama moodi nagu nimetaja liik.

## 4. Korall: 92,65 protsenti täpsust, F1 0,780 ja pleegituse viga 20,57 protsenti ühes reas

**Fakt:** DigiWatch (Ecological Informatics, vastu võetud) hindas 3 400 veealust korallipilti 16 hägususe eemaldamise mudeliga ilma füüsilise värvikaardita: täpsus 92,65 protsenti, F1 0,780, pleegituse keskmine absoluutviga 20,57 protsenti. ReefNeti võrdlus (umbes 925 000 märget, 76 allikat) näitab, et null-näitega mudelid kukuvad uues kohas: BioCLIP2 makrotagasikutsumine 23,5 protsenti testi peal ja 43,2 protsenti uues kohas, parim suur keele-pildimudel 5,1 ja 15,2 protsenti; eksperdid kontrollisid ainult umbes 8 962 märget. Suure Vallrahu taaskülvi toru saavutas viiel kohal paigaldamise täpsuse 77,8 protsenti ekspertide märgete vastu, aga alam-pildi klassifikatsioon 89,1 protsenti.

**Huvi koos võrdlusega:** DigiWatchi tegijad võidavad suure täpsuse pealt; võrdlus F1 ja veaga näitab, et pleegituse suurus, mitte klass, on nõrk koht. ReefNeti tegijad võidavad vastupidi: nemad mõõdavad kukkumist ja nende võit on aus nimetaja. **Originaali tee:** värvikaart on originaal, mille DigiWatch asendab digitaalse viitega — küsimus on, kas asendus on originaali tee või originaali jäljendus. Eksperdi märge on originaal, aga ainult 8 962 märge peal. **Mutatsioonid:** 92,65 / 94,43 / 97 (mAP) / 77,8 on eri ülesanded; „koralli AI on üle 90 protsendi täpne" on mutatsioon. **Omaniku olek:** omanikud on uurijad; ReefNeti kokkuvõte selles käigus on AI tehtud kokkuvõte artiklist hoiatusega, et arvud võivad valed olla — silt Tõenäoline, kuni algartikkel loetakse.

**Loogika-tuletus:** Paigaldamise täpsus 77,8 ja klassifikatsioon 89,1 on sama lõhe nagu lestal ja liustikul: õige silt ja õige tegu on eri astmed. Siin maksab vea hind korall ise: vale kohta külvatud seade on jääde meres.

## 5. Telefoni maavärin: päritolu muudab arvu juhuslikuks

**Fakt:** Nutitelefonide kiirendusmõõturite maavärina varajase hoiatuse võrdlus (35,4 miljonit kahe sekundi akent, umbes 186 000 salvestust) leidis, et jõudlus püsib sama instrumendiklassi sees, langeb 50 Hz telefoni salvestustel ja kukub juhuslikkuse tasemele 25 Hz juures. Koond-AUC järgi parim mudel (0,9688) ei olnud fikseeritud valehäire eelarve juures parim; seal võitis tähelepanumudel (AUC 0,9617).

**Huvi koos võrdlusega:** Tegijad võidavad selle pealt, et nad mõõdavad päritolu kaupa ja näitavad edetabeli pöördumist; võrdlus on koondarv vs eelarvega arv. **Originaali tee:** originaal on seismomeetri salvestus; telefon on silt, mille kvaliteet sõltub proovivõtu sagedusest — originaali tee katkeb 25 Hz juures täielikult. **Mutatsioonid:** üks AUC ilma päritoluta on mutatsiooni seeme; kolm päritolu annavad kolm eri arvu samale mudelile. **Omaniku olek:** omanikud on uurijad, arvud on nende lehel; ajakirja versioon on Cluster Computing 30(1), 47 — kontrollkäiku algallika kinnitus.

**Loogika-tuletus:** See on nimetaja liigi uus väärtus vana välja sees: nimetaja ei ole ainult liik (kaebus/küsitlus/klassifikaator/register/roomamine), vaid ka päritolu klass. Sama mudel, sama ülesanne, eri instrument — arv ei ole mudeli omadus, vaid mudeli ja instrumendi paari omadus. Fooride „maailm" ja telefoni „päritolu" on sama väärtus kahes nurgas: tingimus, mille sees arv kehtib.

## 6. Maksuaudit: eesmärk on valik ja valiku muutmine kaotab kallaku

**Fakt:** OECD küsitluses kasutas AI-d maksuhaldustest 9 protsenti 2016. aastal ja 69 protsenti 2023. aastal. USA rahandusministeeriumi ja IRS-i andmetel auditeeriti mustanahalisi maksumaksjaid 2,9–4,7 korda sagedamini kui teisi, kuigi IRS rassi ei registreeri; suur osa erinevusest tuli auditivaliku eesmärgist: tagastatavate soodustuste ülenõuete eelistamine. Algoritm, mis maksimeerib alateatatud maksu leidmist, ei oleks mustanahalisi nõudjaid sagedamini auditeerinud. IRS võttis leiud 2023. aasta mais omaks ja muutis tagastatavate soodustuste auditite valikut. Auditivalik on maksumenetluse kõige vähem reguleeritud etapp; valikukriteeriumide salajasus on mitmes riigis kaitstud.

**Huvi koos võrdlusega:** Maksuhaldus võidab leitud raha pealt; võrdlus on see, keda ei auditeerita — valiku teine pool, mida keegi ei mõõda avalikult. Uurijad võidavad selle pealt, et nad näitasid eesmärgi, mitte mudeli süüd. **Originaali tee:** originaal on maksumaksja tegelik tulu; mudel näeb ainult varasemate auditite tulemusi, mis on olemas ainult auditeeritute kohta — originaali tee on ring. **Mutatsioonid:** 2,9–4,7 korda (uuring) vs 3–5 korda (teised allikad) on sama leiu ümardusmutatsioon; vahemik on aus, üks arv oleks vale. **Omaniku olek:** omanik IRS tunnistas leiu ja muutis valikut — omaniku tunnistus, mitte eitus (fail 96 neljas olek sai vastandi).

**Loogika-tuletus:** See on atlase puhtaim näide, et definitsioon on võim (fail 06) eesmärgi kujul: „risk" ei ole looduse omadus, vaid valik, mida maksimeerida. Mudelit ei muudetud, eesmärki muudeti ja kallak kadus. Vaidlustamise korrutis (fail 63) siin ei tööta, sest valitud maksumaksja ei tea, et ta valiti, ja valimata ei tea, et ta pääses — vaidlustamise määr on null mõlemal pool, aga põhjus on salajasus, mitte keeld.

## 7. Tolli röntgen: kiirus 26 korda ja täpsus üle 95 protsendi müüja ja riigi lehel

**Fakt:** Korea tolli AI pildihalduse juhtumiuuring väidab kontrolli täpsust üle 95 protsendi käsitsi visuaalse kontrolli vastu, pildi sarnasusotsingu keskmist täpsust 96,7 protsenti ja kiiruse kasvu 26 korda (5 juhtumit minutis kuni 130 juhtumit minutis) Incheoni ja Pyeongtaeki välitutvustustel. XClarity müüja leht väidab narkootikumide tuvastust „kuni 89 protsenti täpsusega" ja „kuni 8 kümnest" kotist ilma ühegi valehäireta, kategooriate kaupa 79–89 protsenti. Austraalia uuring mere-elustiku salakauba kohta: 92 protsenti üldtäpsust, haiuimed 95, merihobused 96, meripurad 86 protsenti, treenitud umbes 300 skanniga tegelikest konfiskeeritud näidistest; juhtiv autor ütles, et AI ei ole hõbekuul ega inimese ja koera asendus.

**Huvi koos võrdlusega:** Korea riik ja konsortsium võidavad kiiruse arvu pealt; võrdlus „käsitsi kontrolli vastu" ei ütle, kui hea käsitsi kontroll on. Müüja võidab „kuni" sõna pealt: parim kategooria on pealkiri, halvim on tekstis. Austraalia uurijad võidavad hoiatuse pealt, nagu ReefNet. **Originaali tee:** originaal on koti sisu, mida näeb ainult avamine; röntgenipilt on silt, mille viga avastatakse ainult siis, kui kott avatakse — valepositiivne avatakse, valenegatiivne mitte kunagi. **Mutatsioonid:** 95 / 96,7 / 89 / 92 on eri ülesanded eri omanikega; „tolli AI on üle 90 protsendi täpne" on mutatsioon. **Omaniku olek:** Korea arv omanik on juhtumiuuringu leht, mitte auditeeritud raport; XClarity omanik on müüja; Austraalia omanik on uurija koos hoiatusega.

**Loogika-tuletus:** See on väravavaht, kelle vea hind on ebasümmeetriline ja nähtamatu ühel pool: läbilastud salakaup ei jäta jälge, kinnipeetud süütu jätab kaebuse. Seega mõõdab iga tagasiside ainult üht viga. Sama kuju on CAPTCHA-l (fail 15) ja vangla kõnemärgel (fail 55): süsteem õpib ainult nendest vigadest, mis teevad häält.

## 8. Ehituse ohutus: „kuni 48 protsenti" ilma baasjooneta ja mutatsioonid 85/50/40/35

**Fakt:** FYLD-i platvormi „kuni 48 protsenti vähem vigastusi ja juhtumeid" pärineb firma aprilli 2025 pressiteatest 2024. aasta kohta: baasjoont, kohtade arvu ega meetodit ei ole; „kuni" on parim tulemus, mitte tüüpiline. Amey kasutuselevõtu leht annab üle 500 piloot-töö, üle 12 000 tuvastatud ohu, üle 80 protsenti aktiivseid kasutajaid ja kuni 50 protsenti kiiremad eeltöö hindamised — vigastuste arvu mitte. Teised müüjad väidavad 85 protsenti vähem vigastusi, 50 protsenti vähem õnnetusi, kuni 40 protsenti vähem registreeritavaid vigastusi ja keskmiselt 35 protsenti madalamat vigastuste määra partnerkohtadel. 2026. aasta ülevaade 25 eelretsenseeritud uuringust: 68 protsenti juhtumiuuringud või simulatsioonid, ainult 16 protsenti tugev empiiriline katsetamine.

**Huvi koos võrdlusega:** Müüja võidab suure „kuni" arvu pealt; võrdlus on Amey enda leht, kus vigastuste arv puudub ja ohud on loendatud — ohu leidmine ei ole vigastuse ärahoidmine. Kindlustuse huvi on teine: nõuete langus 74 protsenti „kuni" kujul müüb poliisi, mitte ohutust. **Originaali tee:** originaal on vigastatud töötaja; platvorm näeb videot ja hindamist, mitte vigastust. Tee originaalini katkeb seal, kus oht tuvastatakse, aga keegi ei tea, kas vigastus oleks juhtunud. **Mutatsioonid:** 48 / 85 / 50 / 40 / 35 on viis eri arvu sama väite kohta — Maerski muster (fail 95) ehitusel; mutatsioonide arv on siin viis ja silt langeb automaatselt. **Omaniku olek:** omanik on müüja pressiteade; kasutaja Amey ei kinnita vigastuste arvu enda lehel — omaniku vaikimine, mitte eitus ega tunnistus.

**Loogika-tuletus:** Omaniku olekuid on nüüd viis: tunnistus (IRS), eitus (Photta, fail 95), vaikimine (Amey), puudumine (Maersk) ja varjatus (maksuvalik). Vaikimine on nõrgem kui eitus, aga tugevam kui puudumine, sest kasutaja leht on olemas ja vigastuste rida on seal tühi. Tühi rida olemasoleval lehel on andmed.

## Kuumad leiud sellest käigust

1. **Fakt:** Üleujutusmudel kaotab riiklikule elava veemõõtjaga mudelile 0–1 päeva horisondil ja on võrdne 7. päeval; riiklike andmete lisamine tõstis oskuse 0,57-lt 0,73-le 279 mõõtja peal. Miks oluline: originaal võib olla elav mõõtja ja silt võidab ainult seal, kus originaali ei ole või horisont on pikk.
2. **Fakt:** Maksuauditi kallak 2,9–4,7 korda tuli eesmärgist, mitte mudelist; eesmärgi muutmine kaotas kallaku ja IRS tunnistas leiu 2023. Miks oluline: definitsioon on võim eesmärgi kujul ja omaniku tunnistus on omaniku eituse vastand.
3. **Loogika-tuletus:** Arv kehtib tingimuse sees: telefoni päritolu (25 Hz juhuslik), foori maailm (simulatsioon vs tänav), liustiku ülesanne (klass vs serv). Miks oluline: nimetaja liik vajab tingimuse väärtust, uut välja ei tule — skeem peab jälle vastu.
4. **Fakt:** Agendikoodi I lugemise tulemust ja TI-Hüppe tulemusi ei ole 16.12.2026 kell 19:17 EET veel avaldatud. Miks oluline: mõlemad jäävad järjekorra ette; agendikoodi stenogrammis otsitakse nüüd ka eesmärki — mida kood maksimeerib, mitte ainult silti ja maksjat.

## Järgmine järjekord (uuendatud 2026-12-16 19:17 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — stenogramm ja hääletus: kas läbis, kas originaali tee, maksja ja eesmärgi kohta küsiti (AB 723 ja maksuauditi mõõdupuu), muudatusettepanekute tähtaeg.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise pealt, alamkiht 7a, huvi, nimetaja liik ja tingimus kohe.
3. **Kontrollkäik 22** — far-out 21 nõrgad arvud: WMO raporti täistekst, ReefNeti algartikkel, Korea tolli 95 protsendi alus, FYLD-i 48 protsendi baasjoon; mutatsioonide loendus vanadel kaartidel.
4. **Süntees 21** — kas tingimus (päritolu/maailm/ülesanne) ja omaniku viis olekut muudavad skeemi või on jälle välja uued väärtused.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Riigikogu päevakord 14.–17.12.2026, punkt 26 agendikood 1092 SE I lugemine, tulemust ei ole: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe kutseharidusse laienemine, üle 9 000 õpilase, tulemused 2026 lõpuks: https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education
- WMO/Google üleujutuse piloot, 279 mõõtjat, 0,57 kuni 0,73: https://hooraymachine.com/story/climate-wmo-ai-flood-forecasts-checked-279-river-gauges-four-countries-improved-national-data
- Liustiku serva viga kuni 221 m vs inimene 38 m: https://pubmed.ncbi.nlm.nih.gov/42009335/
- Toronto fooride simulatsioon, koguaeg umbes 19 protsenti vähem: https://www.itskrs.its.dot.gov/2026-b02025
- Charlotte'i bussieelistus, busside hilinemine 51,67 vs autode 9,00 protsenti: https://www.itskrs.its.dot.gov/2026-b02032
- DigiWatch korall, 92,65 protsenti ja F1 0,780: https://www.linkedin.com/posts/ku-center-for-autonomous-robotic-systems_digiwatch-reframing-underwater-image-dehazing-activity-7530991026921103360-QY7T
- Koralli taaskülv, paigaldamine 77,8 vs klassifikatsioon 89,1 protsenti: https://arxiv.org/abs/2509.01019v2
- Telefoni maavärin, päritolu ja 25 Hz juhuslikkus: https://muhammedsara.github.io/publication/cluster-2027-edge-ai-seismic/
- Maksuauditi valik, eesmärk ja 2,9–4,7 korda: https://revue-libre-de-droit.fr/who-reads-the-return-first-risk-scoring-tax-audit-selection
- Korea tolli AI, üle 95 protsenti ja 26 korda kiirem: https://apolitical.co/en/navigator/case-studies/ai-integrated-customs-video-management-solution
- XClarity müüja arvud, kuni 89 protsenti: https://www.xclarity.ai/
- FYLD kuni 48 protsenti ilma baasjooneta, Amey leht: https://bimbusiness.substack.com/p/ai-wont-make-your-site-safer

*Uuendatud: 2026-12-16 19:17 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
