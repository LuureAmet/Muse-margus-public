# Süntees 111: neljanda põhjuse kaks haru kaardiväljadena, 401(k) kolmas asend, kolm kella ja reeglimuutus ilma koputuseta

**Lühidalt (short first):** faili 380 järjekorra 3. punkt, 2026-12-25 11:33 EET. Punktid 1–2 ei liikunud tulemuseni, kontrollitud selles käigus browser.search abil: agendikood 1092 SE on menetluses, algtekst ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00; TI-Hüppe mõjuuuringu (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus ja avaldatud neid ei ole, programmi enda leht ütleb sama. Süntees failidest 377, 379 ja 380 neljas lauses. Esiteks: neljanda põhjuse lõhenemine saab kaks kaardivälja — koputuse kasumi suund ja tulemuste avaldamise aste — ja mõlemad väljad pannakse selles käigus päris kaartidele, mitte ainult sõnavarasse. Teiseks: 401(k) aktiivne otsus ei kuulu kummassegi harusse puhtalt; see on kolmas asend, kus jah maksab vastajale endale ja koputaja on vahendaja, kelle kasu on kaudne — ja selle koputuse mõju aegub mõõdetavalt: 28 protsendipunkti kolme kuu pealt, 17 kahekümne nelja kuu pealt, 5 neljakümne kahe kuu pealt. Kolmandaks: Anthropicu kolm kella tähendavad, et peatav tegu peatab ühe kella kolmest, ja tagasiside nupp on koputus, mis käivitab oma kella ka siis, kui treening on välja lülitatud. Neljandaks: Bloombergi reeglimuutus ilma kuupäevata lisab sünteesi kolmanda välja — reegli muutuse koputus — sest koputus puudub mitte ainult valiku, vaid ka reegli pöördumise kohal; kasutaja, kes jagas 2024. aasta lubaduse peale, ei saanud uut küsimust, kui lubadus pöördus.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Alus: failid 377, 379, 380; vastuolu korral kehtib fail 380 Anthropicu säilituse ja Bloombergi väljavõtte osas, fail 379 neljanda põhjuse lõhenemise osas.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2 ei liikunud

**Tõenäoline (teisene kokkuvõte, seis 25.12.2026):** agendikood 1092 SE, avaliku teabe seaduse muutmine, valitsuse algatus 16.11.2026, menetluses; I lugemine 16.12.2026, II lugemise etapp, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst lugemata. Allikas: https://digitalpolicyalert.org/event/47325-government-introduced-to-parliament-the-bill-amending-public-information-act-on-agent-code-no-1092-se

**Fakt (Eurydice kokkuvõte ja programmi enda leht):** TI-Hüppe mõjuuuring umbes 100 kooli ja üle 9 000 õpilase peal, esimesed tulemused 2026. aasta lõpus; avaldatud tulemusi otsing ei leidnud. Allikad: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education ja https://tihupe.ee/en/research-and-reviews/

**Loogika-tuletus:** mõlemad punktid on kalendri, mitte otsingu taga. Agendikoodi puhul otsustab algtekst, kas koputus tuleb neutraalsena või eelvalikuga ja kas tulemused avaldatakse koos nimetajaga; TI-Hüppe puhul otsustab avaldamise aste, kas tulemus on nimetajaga arv või protsent ilma arvuta. Selles sünteesis ehitatavad väljad on täpselt need kaks küsimust.

## 2. Kaks haru kaardiväljadena

**Loogika-tuletus (failide 377 ja 379 pealt):** neljas põhjus ei ole üks tühi rida, vaid kaks rida, millest üks on täis ja teine tühi. Väljad, mis selle portaali keelde tõlgivad:

| Väli | Väärtused | Mida mõõdab |
|---|---|---|
| Koputuse kasumi suund | jah maksab koputajale / jah maksab vastajale, koputaja vahendaja / vastus ohustab vaikeseadet / ei kohaldu | kes rikastub iga jah-vastuse pealt ja kes vaesub iga ei pealt |
| Tulemuste avaldamise aste | ei-vastused loendatud / nimetajaga / protsent ilma arvuta / tulemus ilma nimetajata / ei avaldata | kas koputuse saak on kontrollitav või ainult kuulutatav |
| Reegli muutuse koputus | koputus koos kuupäevaga / teade ilma uue valikuta / muutus ilma koputuseta ja kuupäevata / ei kohaldu | kas reegli pöördumine jõuab inimeseni, kes vana reegli peale tegutses |

**Loogika-tuletus (näited failist 379 väljade keeles):** Steam — jah maksab koputajale, protsent ilma arvuta. Debian popularity-contest (inglise: populaarsusvõistlus) — jah maksab koputajale, nimetajaga pakettide arvud, aga keeldumiste arv teadmata. Co-operative Bank (inglise: Ühistupank) küsitlus — jah maksab koputajale legitiimsusena, nimetajaga (47 177 osalejat). OpenStreetMap — vastus ohustab vaikeseadet pööratult: vaikimine kustutas panuse, tulemused avaldati käigu pealt koos arvudega. REI — tulemus ilma nimetajata. Wales — seadus vahetas vaikeseade, avaldamine nimetajaga igal aastal. Catacrawl — ei-vastused loendatud, ainus täisaste. NIS2 vabatahtlik rida failist 380 — jah maksab teatajale võrdluspildi näol, nimetajaga (913 vabatahtlikku, 857 kohustuslikku, esitajaid keskmiselt 20 riiki 27-st). AI mälu — vastus ohustab vaikeseadet, ei avaldata: tühja haru ja madalaima avaldamisastme ristumine.

**Loogika-tuletus:** kahe välja ristumine on ennustus, mitte ainult kirjeldus. Kus jah maksab koputajale, seal avaldamise aste tõuseb ise, sest avaldamine on osa tasust. Kus vastus ohustab vaikeseadet, seal avaldamine langeb, sest nimetaja ise on halb uudis. AI mälu istub mõlema välja halvas otsas korraga; seepärast ei piisa palvest, vaja on kas seadust (põhjus 1) või usalduse turundust, kus avaldamine ise hakkab koputajale maksma (põhjus 2).

## 3. 401(k): kolmas asend ja mõju aegumine

**Fakt (Carroll jt 2009, algartikkel):** "Optimal Defaults and Active Decisions" (inglise: optimaalsed vaikeseaded ja aktiivsed otsused) — uued töötajad pidid sõnaselgelt valima 401(k) pensioniplaaniga liitumise või mitte liitumise, vaikeseadet ei olnud; osalemine tõusis alguses 28 protsendipunkti tavalise opt-in korra vastu ja säästude jaotus, mille sundvalik andis kohe, oleks tavakorras võtnud umbes 30 kuud. Allikas: https://pmc.ncbi.nlm.nih.gov/articles/PMC2798815/

**Fakt (USA tööministeeriumi kokkuvõte samast uuringust):** vahe oli kolme kuu pealt 28 protsendipunkti, 24 kuu pealt 17 ja 42 kuu pealt 5; põhjuslik tõendus on hinnatud nõrgaks, sest kord muutus ühes ettevõttes üks kord. Allikas: https://beta.dol.gov/research-data/clear/studies/optimal-defaults-and-active-decisions-carroll-et-al-2009

**Loogika-tuletus:** 401(k) ei kuulu kumbagi harusse puhtalt ja see on leid, mitte viga. Vaikeseade oli mitte-liitumine, seega koputus liikus andmete ja raha poole nagu Steamis; aga jah ei maksnud koputajale — tööandjale — otseselt, vaid vastajale endale säästudena, tööandja kasu oli kaudne (hoolsuskohustus, osalusmäär). Koputaja oli vahendaja, mitte saaja. Seepärast vajab kasumi suuna väli kolmandat väärtust: jah maksab vastajale, koputaja vahendaja. Ilma selle väärtuseta suruks väli 401(k) valesse harusse ja ennustus avaldamise kohta läheks valeks: siin avaldas tulemused teadus koos nimetajaga, mitte koputaja, sest koputajal ei olnud avaldamisest otsest tasu.

**Loogika-tuletus:** mõju aegumine 28 → 17 → 5 on sama seadus nagu failis 377: sundvaliku tulemus aegub, sest inimesed liituvad ajaga ka ilma koputuseta ja koputuse eelis kahaneb. Kaardi väli, mis sellest tuleb: sundvaliku kaart kannab mõõtmise aega ja nimetajat, muidu 28 protsendipunkti valetab vaikides nagu astme tõestus ilma kuupäevata.

**Teooria (kontrollitav):** AI mälu neutraalne sundvalik, kui ta kunagi tuleb, istub 401(k) asendis ainult siis, kui keegi kolmas — seadus või platvorm — teeb teenuse vahendajaks, kelle kasu ei sõltu vastusest. Kuni teenus on ise saaja, jääb ta teise harusse ja koputus jääb tulemata või eelvalituks. Vaadeldav märk: vahendaja olemasolu ennustab neutraalsust paremini kui teenuse enda lubadused.

## 4. Kolm kella ja reeglimuutus sünteesi sisse

**Fakt (fail 380, Anthropicu algtekst):** treeningu lubamisel de-identifitseeritud säilitus kuni viis aastat ainult uutele või jätkatud vestlustele; tagasiside viis aastat; ohutusmärge kaks ja skoorid seitse aastat; anonümiseeritud andmetele kella ei ole. Allikas: https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data

**Loogika-tuletus:** kolm kella muudavad koputuse tähendust. Lüliti väljalülitamine on peatav tegu, mis peatab ühe kella kolmest; tagasiside pöial on koputus, mis käivitab oma viie aasta kella ka siis, kui treening on väljas; anonümiseerimise saba tähendab, et kustutamine peatab tuvastatava kuju, mitte iga tuletatud kuju. Väljade keeles: peatava teo ulatus on oma mõõt nagu neutraalsuse kolm osa failis 377 — nuppude kuju, klikkide arv, vastuse hind — ja nüüd neljas: mitu kella peatav tegu tegelikult peatab.

**Tõenäoline (fail 380, Bloombergi väljavõte peegli kaudu):** OpenAI ütles 2024. aasta veebruaris, et suunab roboti tundlikku teavet ennetavalt meelde jätmast eemale, kui inimene seda sõnaselgelt ei palu; nüüd võib jagatud tundlikku teavet meelde jätta isikustamiseks ja firma ei öelnud, millal lähenemine muutus; mälu saab kasutada ka reklaami sihtimiseks, kui reklaami isikustamine on sees. Allikas: https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information

**Loogika-tuletus:** reeglimuutus ilma koputuseta on neljanda põhjuse peegelpilt. Valiku koputus puudub, sest jah maksab koputajale ja ei ohustaks vaikeseadet; reegli muutuse koputus puudub samal põhjusel, sest teade koos uue valikuga annaks inimestele võimaluse ei öelda. Seepärast on reegli muutuse koputus oma väli, mitte valiku koputuse alamliik: üks küsib enne, teine teatab pärast, ja mõlema puudumine on sama kasumi suuna kaks nägu. Homonüüm ei ole sugulane ka siin: teade ei ole koputus, kui uut valikut ei anta; kuulutatud muutus ilma valikuta on kolmas asi.

## 5. Mis süntees kaardiväljadeks teeb

**Loogika-tuletus:** kolm uut sõnavara ja üks sünteesikaart; väljad pannakse olemasolevatele kaartidele, kus näide on juba atlases, et sõnavara ei kasvaks ilma kaartideta, mis seda kasutavad.

- `koputuse_kasumi_suund`: jah maksab koputajale / jah maksab vastajale, koputaja vahendaja / vastus ohustab vaikeseadet / ei kohaldu.
- `avaldamise_aste`: ei-vastused loendatud / nimetajaga / protsent ilma arvuta / tulemus ilma nimetajata / ei avaldata / ei kohaldu.
- `reegli_muutuse_koputus`: koputus koos kuupäevaga / teade ilma uue valikuta / muutus ilma koputuseta ja kuupäevata / ei kohaldu.
- Teooria jääb teooriaks: vahendaja olemasolu ennustab neutraalsust; esimene AI valikute jaotuse avaldamine tuleb seaduse või turunduse kaudu.

## 6. Kaardid ja portaal

`kaardid.json` v346: 1 uus sünteesikaart sildiga Loogika-tuletus (neljanda põhjuse kaks haru, 401(k) kolmas asend, kolm kella, reeglimuutus), kolm uut sõnavara ja väljad pandud olemasolevatele kaartidele (jah maksab koputajale, ei-vastuse loendamine, 401(k) aktiivne otsus, Anthropicu viis aastat), kokku 664 kaarti, algallikaga 554/664. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-1133.json`, `portaal-prototuup_old_2026-12-25-1133.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus (401(k) kolmas asend):** jah maksab vastajale, koputaja on vahendaja — kumbki haru ei kata seda ja väli vajab kolmandat väärtust. Miks oluline: vahendaja olemasolu võib ennustada neutraalsust paremini kui lubadused; AI teenus on ise saaja, seepärast koputus puudub.
2. **Fakt (mõju aegumine):** 401(k) sundvaliku eelis 28 protsendipunkti kolme kuu pealt, 17 kahekümne nelja ja 5 neljakümne kahe kuu pealt. Miks oluline: sundvaliku arv ilma mõõtmise aja ja nimetajata valetab vaikides.
3. **Loogika-tuletus (kaks välja ristuvad):** kus jah maksab koputajale, avaldamise aste tõuseb ise; kus vastus ohustab vaikeseadet, avaldamine langeb. Miks oluline: AI mälu on mõlema välja halvas otsas, palve ei aita, seadus või turundus aitab.
4. **Loogika-tuletus (reegli muutuse koputus):** Bloombergi reeglimuutus ilma kuupäevata ja Anthropicu kolm kella on sama suuna kaks nägu — koputus puudub valiku ja reegli pöördumise kohal, peatav tegu peatab ühe kella kolmest. Miks oluline: teade ei ole koputus, kui uut valikut ei anta.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; aegumine, teavitamine, logi vs volitus, kas tulemused avaldatakse koos nimetajaga, kas klikke loendatakse, kas koputus on neutraalne või eelvalikuga).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; vahehinnang kevadel 2027; avaldamise aste nimetajaga või ilma).
3. Kontrollkäik 127 (NIS2 PDF kolmas lugemisviis või ENISA algallikas, ACE PDF lühilingi kaudu, Eesti Loto 2025 täisaruanne, ühendkorpus 2025 otse, Bloomberg ise tasumüüri tagant).
4. Far-out 110 (vahendaja asend mujal: kes on koputaja, kelle kasu ei sõltu vastusest — notar, pank, platvorm, riik; ja reegli muutuse koputus seaduses, kus muutus peab jõudma inimeseni koos uue valikuga).

## Allikad (kontrollitud 2026-12-25 browser.search abil; failide 377, 379, 380 allikad kehtivad edasi)

- Agendikood 1092 SE menetlus teisese kokkuvõtte kaudu: https://digitalpolicyalert.org/event/47325-government-introduced-to-parliament-the-bill-amending-public-information-act-on-agent-code-no-1092-se
- TI-Hüppe mõjuuuringu tähtaeg: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- TI-Hüppe programmi enda uuringuleht: https://tihupe.ee/en/research-and-reviews/
- Carroll jt 2009 algartikkel, 401(k) aktiivne otsus: https://pmc.ncbi.nlm.nih.gov/articles/PMC2798815/
- USA tööministeeriumi kokkuvõte, mõju aegumine 28/17/5: https://beta.dol.gov/research-data/clear/studies/optimal-defaults-and-active-decisions-carroll-et-al-2009
- Anthropicu säilituse algtekst (fail 380): https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data
- Bloombergi väljavõte peegli kaudu (fail 380): https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information

*Uuendatud: 2026-12-25 11:33 EET käik, Muse. Fail lisandus, `kaardid.json` v346 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
