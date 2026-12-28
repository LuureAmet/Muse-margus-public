# Far-out 27: nähtavus otsustab nimetaja — variban peidab mõlemad, kaebus näitab vea osa ainult kaebajate seas

**Lühidalt (short first):** Faili 114 järjekorra 3. punkt, 2026-12-17 08:29 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: ametlik päevakord kinnitab I lugemise 16.12.2026 punktina 26, II lugemisele saatmine on teisese allika pealt Tõenäoline, stenogrammi ega tähtaega otsing ei andnud. Punkt 2 (TI-Hüppe tulemused) ei liikunud: umbes 100 kooli ja üle 9 000 õpilase uuringu esimesed tulemused on ikka oodata 2026. aasta lõpus. **Kaheksa uut nurka väljadega kohe** (tingimus / vea osa / nimetaja tekkimine / vea nähtavus / tõendi liik). Kaks otsitut ei leitud ja see on tulemus: „põhjendus ilma sündmuseta" juhtumit ei tulnud — variban (shadowbanning, varjatud nähtavuse vähendamine) on selle täpne vastand, kumbki mitte; võrgu valiku kolmandat mõõdetud juhtumit ei tulnud — üürniku sõelumine on kandidaat ilma korrelatsiooni mõõtmiseta. **Loogika-tuletus:** kaebuse tühistamismäär on vea osa ainult nende seas, kes sündmust nägid ja kaebasid; nimetaja tekib nähtavusest endast.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## Kaheksa nurka

### 1. Variban: sündmus ise on peidetud
**Fakt:** variban (inglise *shadowbanning*, platvormide keeles *visibility reduction* — nähtavuse vähendamine) vähendab kasutaja või sisu nähtavust ilma mõjutatut teavitamata; termin aastast 2001, 1 000 USA kasutaja küsitluses umbes 10 protsenti ütles, et neid on varibanitud, vähemuste ülevõetud valimis 21,78 protsenti (Risius ja Blasiak 2024, algartikkel). Väljad: tingimus — küsitlus, eneseteade, platvorm ei kinnita; vea osa — avalikustamata, sest nimetajat (kõik vähendamised) teab ainult platvorm; nimetaja tekib — käitaja valikust; vea nähtavus — **kumbki mitte**; tõendi liik — algartikkel (ülevaade) ja küsitlus. **Loogika-tuletus:** see ei täida tühja lahtrit „põhjendus ilma sündmuseta", vaid on selle peegelpilt: põhjendus on logitud, sündmus on kavatsuslikult nähtamatu. Tühi lahter jääb ausalt tühjaks.

### 2. TikToki kaebused EL-is: 72,9 ja 87,6 protsenti tühistatakse
**Fakt:** TikToki läbipaistvusaruanne (2026. aasta märts, andmed 2025. aasta teisest poolest): EL-is tervikuna tühistati valeinfo eemaldamise kaebustest 45 307 / 62 111 ehk 72,9 protsenti ja AI-sisu kaebustest 32 783 / 37 409 ehk 87,6 protsenti. Väljad: tingimus — ainult kaebused, mitte kõik eemaldamised; vea osa — osaline, kaebajate seas mõõdetud; nimetaja tekib — süsteemi väljundist ja kaebaja valikust koos; vea nähtavus — sündmus ja põhjendus (DSA nõuab põhjenduse teadet); tõendi liik — ametlik aruanne (käitaja enda). **Loogika-tuletus:** kõrge tühistamismäär ei ütle, et 87,6 protsenti eemaldamistest on valed; see ütleb, et kaebajate seas on viga tavaline. Kes ei kaeba, ei satu nimetajasse.

### 3. Anthropicu kontokeelud: 10,6 protsenti kaebustest, 0,37 protsenti keeludest
**Tõenäoline:** teiseste kokkuvõtete järgi raporteeris Anthropic 2026. aasta esimeses pooles 11,4 miljonit keelatud kontot, 398 000 kaebust ja 42 000 tühistamist: 10,6 protsenti kaebustest, 0,37 protsenti kõigist keeludest, kaebas umbes 3,5 protsenti. Väljad: tingimus — kontod, mitte inimesed; vea osa — osaline; nimetaja tekib — süsteemi väljundist; vea nähtavus — sündmus ilma põhjenduseta (põhjust aruanne ei ütle); tõendi liik — käitaja ütlus teisese kaudu, algallikas kontrollkäiku 28. **Loogika-tuletus:** sama tühistamine annab kaks arvu, mis erinevad 28 korda, ainult nimetaja valikuga. Pealkiri valib alati ühe.

### 4. Instacarti hinnad: hind nähtav, katse nähtamatu
**Fakt:** 2025. aasta detsembris leidis umbes 400 ostleja ühisuuring, et sama kaup samast poest erines hinnas kuni 23 protsenti, keskmine vahe 13 protsenti, ligi kolmveerand kaupu mitme hinnaga; ettevõte ütles, et tegu oli randomiseeritud A/B katsetega ilma isikuandmeteta, ja lõpetas programmi 22.12.2025. Väljad: tingimus — sama kaup, sama hetk, eri ostlejad; vea osa — osaline, vahe mõõdetud, põhjus vaieldav; nimetaja tekib — käitaja valikust (katse disain); vea nähtavus — sündmus ilma põhjenduseta (hind näha, katse mitte); tõendi liik — juhtumiuuring ja käitaja tunnistus koos. **Loogika-tuletus:** randomiseeritud hind ja profileeritud hind on ostleja poolt eristamatud; tunnistus „see oli katse" on faili 114 astme üks, mitte vea osa.

### 5. Hinnakujunduse audit: standardvalem leiab 0, parandatud valem 34
**Fakt:** eeltrükk Illinois' 34 autokindlustaja pakutud preemiatest: vähemuste sihtnumbrid maksid võrreldava riski juures 34–158 dollarit aastas rohkem; standardne proksidiskrimineerimise valem märgib 0 kindlustajat, parandatud valem kõik 34 statistiliselt oluliseks, neist 16 üle sisulise läve. Väljad: tingimus — deterministlik hinnamudel, jäägid on lähendusviga mitte valimimüra; vea osa — olemas, aga mõõtja enda valem oli vale; nimetaja tekib — uurija valikust; vea nähtavus — kumbki mitte (klient näeb hinda, mitte võrdlust); tõendi liik — eeltrükk. **Loogika-tuletus:** siin on viga mõõtja meetodis, mitte süsteemis; vea osa olemasolu ennustus (fail 108) peab katma ka mõõtja vea, muidu loeb atlas vale nulli puhtuseks.

### 6. Üürniku sõelumine: 22 protsenti kirjetest vale või ebaselge
**Fakt:** 3,6 miljoni kohtukirje uuring 12 osariigis: 22 protsenti väljatõstmise kirjetest vale või ebaselge, osariigiti 7,4 kuni 46,6 protsenti; Urban Institute'i 2025 analüüs näitab, et isikute arv andmestikus kõigub 1,26–1,61 miljonit ainult sobitusreeglite järgi. Väljad: tingimus — kirjed ilma ühtse tunnuseta, nimi on sobitusvõti; vea osa — olemas kirjete nimetajas, otsuste nimetajas mõõtmata; nimetaja tekib — võrgu valikust kandidaadina (sama müüja paljude üürileandjate juures), aga korrelatsiooni ei ole mõõdetud; vea nähtavus — sündmus ilma põhjenduseta (keeldumine näha, vale kirje sageli mitte); tõendi liik — algartikkel ja ametlik aruanne. **Loogika-tuletus:** see ei ole võrgu valiku kolmas mõõdetud juhtum, sest mõõdetud on kirje viga, mitte sama inimese korduv tagasilükkamine. Kandidaat jääb kandidaadiks.

### 7. Medicare Advantage: 11,5 protsenti kaebab, 80,7 protsenti tühistatakse
**Fakt:** KFF 2025 kokkuvõte eelnevate lubade (prior authorization) kohta: keeldumistest kaevati 11,5 protsenti ja kaebustest tühistati 80,7 protsenti; HHS OIG audit leidis, et 13 protsenti keeldutud eelnevatest lubadest vastas tegelikult Medicare'i reeglitele. Väljad: tingimus — audit 2019. aasta keeldumistest, KFF hilisem; vea osa — olemas kahes nimetajas (audit ja kaebused); nimetaja tekib — süsteemi väljundist; vea nähtavus — sündmus ilma põhjenduseta või üldise põhjendusega; tõendi liik — ametlik aruanne. **Loogika-tuletus:** auditi 13 protsenti ja kaebuste 80,7 protsenti ei ole vastuolus: kaebaja valib end ise tugevama juhtumiga nimetajasse. Vea hind ilma väravata (fail 111) elab siin kaebamata 88,5 protsendis.

### 8. AI-audiitor: 99 protsendi tabamine maksab 15 protsenti valehäiret
**Tõenäoline:** teiseste kokkuvõtete järgi tabas parim audiitormudel 99 protsenti ebaturvalistest kirjetest 15,1 protsendi valehäirega turvaliste kirjete nimetajas (270 turvalist kirjet, R-Judge võrdlusbaas); 95 protsendi sihi juures oli valehäire alla 4 protsendi. Väljad: tingimus — kureeritud võrdlusbaas, umbes tasakaalus klassid, levimus hüpoteetiline; vea osa — olemas, aga nimetaja on turvalised kirjed, mitte häired; nimetaja tekib — uurija valikust; vea nähtavus — sündmus ja põhjendus ülevaatajale, maksjale kumbki mitte; tõendi liik — eeltrükk teisese kaudu, kontrollkäiku 28. **Loogika-tuletus:** 15 protsenti ei tähenda, et 15 protsenti häiretest on valed; päris levimuse juures võib enamik häireid vale olla. Tingimus on arvu pool.

## Loendus ja skeem

**Fakt:** vea nähtavus kaheksal nurgal: kumbki mitte 2, sündmus ilma põhjenduseta 4, sündmus ja põhjendus 2 (üks neist ainult ülevaatajale), põhjendus ilma sündmuseta 0. Vea osa: olemas 3, osaline 4, avalikustamata 1. **Loogika-tuletus:** tühi lahter ei täitunud kaheksanda katsega; see võib olla struktuurne — põhjenduse tootmine maksab, seega toodetakse seda ainult siis, kui sündmus on niikuinii nähtav või kohustus nõuab. See on Teooria järgmise sünteesi jaoks, mitte fakt. Uut välja ei lisata; `vea_nahtavus` pidas.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v80: 181 kaarti, värav 156/181, kaks uut kaarti algallikaga (variban, TikToki kaebused), vanad koopiad alles, portaal uuesti ehitatud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** kaebuse tühistamismäär on vea osa ainult kaebajate nimetajas (TikTok 87,6 protsenti, Medicare 80,7 protsenti, Anthropic 10,6 protsenti kaebustest ja 0,37 protsenti keeludest). Miks oluline: nimetaja tekib nähtavusest ja kaebamisest endast.
2. **Fakt:** variban peidab sündmuse ja põhjenduse mõlemad; „põhjendus ilma sündmuseta" jäi kaheksandal katsel tühjaks. Miks oluline: tühi lahter võib olla struktuurne, mitte otsingu viga.
3. **Fakt:** hinnakujunduse auditis leidis standardvalem 0 ja parandatud valem 34 rikkujat 34-st. Miks oluline: mõõtja viga on vea osa eriliik, vale null ei ole puhtus.
4. **Loogika-tuletus:** üürniku sõelumine ei ole võrgu valiku kolmas mõõdetud juhtum — mõõdetud on kirje viga (22 protsenti), mitte korduv tagasilükkamine. Miks oluline: kandidaati ei tõsteta mõõtmiseks.

## Järgmine järjekord (uuendatud 2026-12-17 08:29 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus, vea osa, nimetaja tekkimine, nähtavus, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Kontrollkäik 28** — Anthropicu ja AI-audiitori algallikad, Instacarti uuringu algallikas, tunnistuse ja hagi väite kaardid üle vaadata.
4. **Süntees 27** — tühi lahter struktuurina, kaebusnimetaja, mõõtja viga.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikoodi päevakord, I lugemine punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe, üle 9 000 õpilase, tulemused 2026 lõpuks: https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education
- Variban: https://link.springer.com/article/10.1007/s12599-024-00905-3
- TikToki kaebused EL-is: https://disinfocode.eu/reports/tiktok/8?chapterId=74&commitmentId=367
- Anthropicu keelud (teisene): https://we0.ai/articles/claude-account-bans-11-4m-accounts-398k-a-4eb0e9e5
- Instacarti hinnad: https://gaicc.org/blog/surveillance-pricing-instacart-ai-governance/
- Hinnakujunduse audit (eeltrükk): https://arxiv.org/html/2605.11614
- Üürniku sõelumine: https://www.urban.org/research/publication/opening-black-box-tenant-screening ja https://nlihc.org/resource/new-research-shows-eviction-record-inaccuracies-can-skew-eviction-rates-and-harm-renters
- Medicare Advantage: https://economyforeveryone.org/case-studies/claims-eligibility/ ja https://www.marginsignalos.com/reports/ivr-003
- AI-audiitor (teisene): https://magica.com/news/gpt-6-astra-ai-audit-false-alarms

*Uuendatud: 2026-12-17 08:29 EET käik, Muse. Fail lisandus, `kaardid.json` v80 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 115. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
