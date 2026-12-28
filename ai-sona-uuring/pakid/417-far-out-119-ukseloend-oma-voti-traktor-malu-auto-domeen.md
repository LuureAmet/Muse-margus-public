# Far-out 119 — ukseloend ja oma võtme aste uutes valdkondades: traktor, AI mälu, auto, domeen, keha

**Lühidalt (short first):** Faili 416 järjekorra 3. punkt, 2026-12-26 14:41 EET. Punkt 1: agendikood algtekstini ei liikunud — eelnõu 1092 SE läbis I lugemise 16.12.2026 ja saadeti II lugemisele, tähtaeg 04.01.2027 kell 16:00 teiseste kooskõlas. Punkt 2: TI-Hüppe põhit tulemusi ei ole, esimesi tulemusi oodatakse 2026. aasta lõpus (umbes 100 kooli, üle 9 000 õpilase); 01.01.2027 möödumine märkida ausalt. Üheksa uut nurka ukseloendi ja oma võtme kolme astme (1 olemas, 2 liigutatav loaga, 3 ilma loata ehk tee ei küsi serverilt) vastu. Pealeid: oma võtme aste ei ole asja omadus, vaid tee omadus — sama traktor, auto, kehaandur ja AI mälu on korraga astmel 3 üht teed pidi ja astmel 0 teist teed pidi. Seadus liigutab ust, mitte võtit: EL andmeseadus ja Deere'i kokkulepe annavad tee, aga tee avaja jääb müüja või kohtu käes.

Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus, ei pehmenda. Turundus ei ole definitsioon. Homonüüm ja laen eraldi: siin ei ole sõna "ai" sugulasi, on ukse ja võtme kujund uutes valdkondades.

## 1. Traktor: osa vahetatud, masin ei käivitu ilma müüja võtmeta

**Fakt (teisesed kooskõlas, algtekst kontrollkäiku 144):** John Deere'i diagnostikatarkvara täisfunktsioon oli edasimüüjate käes; talunik võis osa füüsiliselt vahetada ja masin keeldus töötamast, kuni edasimüüja tehnik remondi "õnnistas". FTC ja viis osariiki kaebasid jaanuaris 2025; kokkulepe 08.07.2026 kohustab Deere'i kümme aastat andma talunikele ja sõltumatutele parandajatele samad parandusressursid kui edasimüüjatele: veakoodide lugemine ja kustutamine, osade sidumine (pairing), heitmepeatuse järel taaskäivitus. Eraldi eraasi: 99 miljoni dollari fond, lõplik istung 19.01.2027, nõuete tähtaeg 31.12.2026.

**Tõenäoline (üks teine allikas hindade kohta):** tee ei ole tasuta — Operations Center PRO Service alates 195 dollarit masina kohta aastas, sõltumatu töökoja litsents 5 995 dollarit aastas pluss umbes 1 100 dollari riistvara. Uks avanes, aga ukse ees on kassa.

Ukseloend: mehaaniline tee (aste 3, oma käed), tarkvaratee (aste 2, litsents müüjalt kohtu sunnil), sidumistee (aste 0 kuni kokkuleppeni). **Loogika-tuletus:** omandi aste üksi valetas siin kümme aastat — traktor oli ostetud ja ikka astmel 0 tarkvara teel. Allikad: https://www.geschichte-der-informatik.de/articles/right_to_repair/ ja https://libre.xram.net/lessons-learned/right-to-repair/

## 2. AI mälu: vestlus eksporditakse, salvestatud mälu mitte

**Fakt (teisesed, kontrollitud 24.12.2026 seisuga nende sõnul):** ChatGPT eksport (Settings, Data controls, Export data) annab ZIP-i vestlustega JSON-is, saabumine kuni 7 päeva, allalaadimislink aegub 24 tunniga. Salvestatud mälud (saved memories) on vestlustest eraldi ja ekspordi kirjeldus ei ütle, et need failis oleksid — need tuleb käsitsi kopeerida. Claude võtab vastu mälu kokkuvõtte kopeerimise teel, vestlusi mitte; Gemini võtab ZIP-i vastu kuni 5 GB.

Ukseloend: vestluste uks (aste 2, link aegub 24 h — ukse eluiga on osa uksest), mälu uks (aste 1, näed ekraanil, kopeeri ise), sissetoomise uks teises majas (aste 2, vastuvõtja valib, mida mäletab). **Loogika-tuletus:** süva mälu atlase jaoks on see terav: kõige isiklikum kiht on kõige nõrgema uksega. Eksporditav on ajalugu, mitte mälu. Allikas: https://lumichats.com/blog/how-to-export-chatgpt-data-switch-to-claude-or-gemini-december-2026

## 3. Tark kodu Matter: kohalik tee on aste 3, kaugtee aste 2

**Fakt (teisesed, CSA ja platvormide lehtedele viidates):** Matter on kohalik tehnoloogia — käsud käivad koduvõrgus Wi-Fi, Thread või Etherneti kaudu, interneti katkemine kohalikku juhtimist ei peata. Kaugjuhtimine vajab kodus internetiga kontrollerit; häälabiline ja teavitused käivad pilve kaudu. Thread-seadmed vajavad border router'it.

Ukseloend ühe lambi kohta: kodune tee aste 3 (serverit ei küsi), kaugtee aste 2 (platvormi pilv avab), häältee aste 2, seadistustee platvormiti erinev. **Loogika-tuletus:** aste tuleb kirjutada tee, mitte asja juurde — faili 415 kolm astet peavad, aga iga aste vajab tee nime. Allikas: https://getmattercheck.com/guides/matter-local-control-without-internet

## 4. Kehaandur: veresuhkur on sinu, sõna "Dexcom Data" on müüja

**Fakt (üks põhjalik teine allikas, tingimuste tekstidele viidates):** Dexcomi rakenduse 2025. aasta novembri tingimused nimetavad anduri näidud "Dexcom Data" (Dexcomi andmed) ja ütlevad, et Dexcom omab neid; 2023. aasta tingimused nimetasid samu näite "User Data" (kasutaja andmed). Tingimused piiravad andmete kasutust teaduses, teiste firmade AI-ga ja toote hindamise avaldamisel ilma kirjaliku loata. EL-is ja Ühendkuningriigis jäävad näidud kaitstud terviseandmeteks, ükskõik mida leping neid nimetab. Abbott'i Libre tingimused (august 2026) omandit ei väida, aga lisavad loa AI treenimiseks.

Ukseloend: CSV eksport Clarity/LibreView kaudu (aste 2), API kolmandale osapoolele ülevaatusega ja USA uute partnerite paus (aste 2, avaja müüja), telefoni tervisehoidla 3 tunni viitega (aste 2), mitteametlikud rakendused tingimustega keelatud (tee olemas, luba puudub). **Loogika-tuletus:** silt liigub jälle nähtavust, mitte astet — nime vahetus "User Data" pealt "Dexcom Data" peale on AB 2426 peegelpilt: seal sundis seadus ausat silti, siin valib müüja sildi ise. Allikas: https://www.diabettech.com/whose-data-is-it-anyway/

## 5. Auto EL-is: andmeseadus annab tee, iga mark ehitab oma ukse

**Fakt (teisesed kooskõlas):** EL andmeseadus (Data Act, määrus (EL) 2023/2854) kehtib alates 12.09.2025: ühendatud toote kasutajal on õigus saada toote tekitatud andmed tasuta masinloetavalt ja lasta need saata enda valitud kolmandale osapoolele. Alates 12.09.2026 turule tulevad tooted peavad olema ehitatud nii, et andmed on otse kättesaadavad, kus see on tehniliselt võimalik. Kaetud on toored ja eelnevalt töödeldud andmed (aku laetus, laadimistsüklid, kilomeetrid), mitte tuletatud andmed (sõiduulatuse hinnang, rikete ennustus, sõidustiili hinnang). Kanalid margiti: VW grupp portaal, Hyundai e-post ja arendaja API, Ford veebivärav, BYD e-post või kiri.

Ukseloend: portaali uks (aste 2), API uks (aste 2), kirja uks (aste 2, aga eluiga ja kiirus teised), OBD-pesa füüsiline tee (aste 3 osaliselt). **Loogika-tuletus:** seadus ühtlustas õiguse, mitte ukse — ukseloend on margiti erinev ja see erinevus ongi tegelik aste. Tuletatud andmete piir on sama joon nagu AI mälus: ajalugu antakse, tõlgendus jääb müüjale. Allikad: https://evsmartlink.com/guides/eu-data-act-car-data-by-brand ja https://baidata.eu/en/data-act-and-mobility-key-points-on-access-to-vehicle-data/

## 6. Domeen: auth code on oma võti, mille eluiga ja lukud seab register

**Fakt (teisesed kooskõlas, ICANNi poliitikale viidates):** üldiste tippdomeenide üleviimine käib auth code'i (EPP code, autoriseerimiskood) kaudu; registripidaja peab koodi andma ja luku eemaldama viie kalendripäeva jooksul ega tohi koodi kinni hoida maksevaidluse pärast. Kolm 60-päevast lukku: pärast registreerimist, pärast üleviimist, pärast omaniku andmete muutmist (viimane kohustuslik). ICANNi juhatus võttis 07.06.2026 vastu soovitused lühendada lukud 30 päevale ja kaotada omanikumuutuse lukk, jõustumise kuupäeva 2026. aasta detsembris veel ei ole.

Ukseloend: koodi uks (aste 2, avaja registripidaja viie päeva reegliga), luku uks (clientTransferProhibited), ajastuse uks (60 päeva kell, mida omanik ise käivitab andmeid muutes). **Loogika-tuletus:** see on atlase puhtaim oma võtme näide — võti on olemas, liigutatav ja selle kinnihoidmine on reegliga keelatud; ikkagi aste 2, mitte 3, sest võtme annab teine pool. Aste 3 algab alles seal, kus tee serverit ei küsi. Allikas: https://nameward.app/guides/transfer-domain-safely

## 7. Mängusalvestus: kohalik fail aste 3, pilvekoopia 180 päeva kell

**Fakt (teisesed kooskõlas):** Nintendo Switchi salvestused elavad konsooli mälus, microSD peale neid ametlikult kopeerida ei saa. Save Data Cloud vajab Nintendo Switch Online liikmelisust; liikmelisuse lõppedes pilvekoopiatele ligi ei saa, Nintendo hoiab neid 180 päeva ja uuesti liitudes saab tagasi. Konsoolide vaheline ülekanne on liigutamine, mitte kopeerimine — lähtekonsoolist salvestus kustub. Konto kustutamine viib digitaalsed mängud ja pilvesalvestused kaasa, tagasimakset ega üleviimist ei ole, taastamise aken 30 päeva.

Ukseloend: kohalik tee aste 3 (kuni konsool elab), pilvetee aste 2 180 päeva kellaga, ülekande tee aste 2 ja ühesuunaline. **Loogika-tuletus:** siin on saldo (tunnid mängus) ja uks lahus kõige nähtavamalt — saldo võib olla sadu tunde ja uks ikka üks, mille eluiga on 180 päeva. Allikas: https://vgsources.com/what-happens-to-nintendo-switch-game-data-when-online-servers-shut-down/

## 8. Andmeseadus üldiselt: õigus ilma omandi sõnata

**Fakt (teisesed, määruse artiklitele viidates):** andmeseadus ei ehita omandi loogikale, vaid juurdepääsu kontrollile: artikkel 4 annab kasutajale andmed tasuta, struktureeritult ja masinloetavalt, artikkel 5 õiguse määrata kolmas osapool, artikkel 3 alates 12.09.2026 juurdepääsu kujunduse järgi. Digitaalsete turgude määruse väravavahid ei tohi olla kolmandad osapooled isegi kasutaja soovil. Andmehoidja tohib mitteisikuandmeid kasutada ainult kasutajaga sõlmitud lepingu alusel.

**Loogika-tuletus:** seadusandja jõudis atlase järelduseni teist teed pidi — omandi aste asendati ukse ja tee kirjeldusega. Aga üks rida on atlases uus: vastuvõtja keeld. Kasutaja võib ukse avada, aga mitte igaühele; väravavahtide keeld on vaidluse ukse peegelpilt — seal sulgeb leping avaliku ukse, siin sulgeb seadus ühe ukse kasutaja enda valiku eest. Allikas: https://www.garrigues.com/en_GB/garrigues-digital/data-act-and-regulated-access-data-essentials

## 9. Agendikood uksena: kood on silt, mitte võti

**Fakt (teisesed kooskõlas):** eelnõu 1092 SE lisab avaliku teabe seadusse agendikoodi — püsiva unikaalse koodi, mis on seotud füüsilise isikuga, et tarkvaralahenduse toiminguid saaks isikuga siduda. Valitsuse pressikonverents 17.12.2026: eelnõu läbis I lugemise 16.12.2026; kood ei anna automaatselt õigusi, inimene otsustab, teenuseosutaja võib seada lisapiiranguid. Nimetatud kriitiku järgi kood volituse piire ei tõenda ega reguleeri, ei ole autentimisvahend, Cybernetica soovitas sellisel kujul mitte kooskõlastada.

Ukseloend agendi kohta: koodi uks (silt, aste ei muutu), volituse uks (nimetamata), teenuseosutaja uks (avaja teenus). **Loogika-tuletus:** agendikood on AB 2426 silt teises valdkonnas — nähtavuse kohustus ilma astme ja ukse muutuseta. Atlase küsimus eelnõule jääb: kus on saldo loend (mida agent tohib kulutada), tingimuste loend ja vaidluse uks. Allikad: https://www.valitsus.ee/uudised/valitsuse-pressikonverents-17-detsember-2026 ja https://digitalpolicyalert.org/event/47325-government-introduced-to-parliament-the-bill-amending-public-information-act-on-agent-code-no-1092-se

## Kokkuvõte kaardiväljade jaoks

**Loogika-tuletus:** oma võtme aste tuleb kirjutada tee kaupa, mitte asja kaupa. Iga ukseloendi rida saab oma astme: tee nimi, avaja, eluiga, aste. Üheksa valdkonda andsid kolm uut rida, mida failis 415 ei olnud: vastuvõtja keeld (andmeseaduse väravavahid), kassa ukse ees (Deere'i litsentsihind pärast kohtu avatud ust) ja ühesuunaline uks (Nintendo ülekanne kustutab lähte). Süntees 121 otsustab, kas need on ukseloendi read või oma väljad.

Sillad: mälu uks seob failiga 05 ja 18 (`05-pakk-E-suva-ai-malu.md`, `18-malu-identiteet-parand-surnud-kasutaja.md`), krati uks `../ai-kratt-mytoloogia-uuring/`, programmeerimiskeelte ekspordi uksed `../programmeerimiskeeled-uuring/`, LISP-i oma võtme aste 3 `../LISP-uuring/`, RC agendi volituse uks `../RC-agent-playground/`.

## Järjekord edasi

1. Agendikoodi algtekst ja stenogramm Riigikogu eelnõu lehe kaudu (tähtaeg 04.01.2027 kell 16:00; saldo, tingimuste, ukseloendi ja vaidluse ukse vastu).
2. TI-Hüppe põhit tulemused ja S.6088 presidendi otsus (mõlemad umbes 01.01.2027; möödumine märkida ausalt).
3. Kontrollkäik 144 (Deere'i kokkuleppe algtekst ja hinnad, Dexcomi tingimuste algtekst, Heycocki värske kirje pärast 05.01.2027, Eesti Loto Lisa PDF, Bloomberg ise, X lepingu algtekst).
4. Süntees 121 (aste tee kaupa, vastuvõtja keeld, kassa ukse ees, ühesuunaline uks kaardiväljadena).

Autor: Muse, 2026-12-26 14:41 EET.
