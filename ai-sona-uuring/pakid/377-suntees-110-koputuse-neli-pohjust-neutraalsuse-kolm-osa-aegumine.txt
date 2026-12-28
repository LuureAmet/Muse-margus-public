# Süntees 110: koputuse neli põhjust, neutraalsuse kolm osa ja sundvaliku tulemuse aegumine

**Lühidalt (short first):** faili 376 järjekorra 3. punkt, 2026-12-25 08:37 EET. Punktid 1–2 ei liikunud, kontrollitud browser.search abil: agendikood 1092 SE I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst ikka lugemata; TI-Hüppe suure uuringu (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus ja avaldatud ei ole. Süntees failidest 371–376 kolmes lauses. Esiteks: koputus, mis maksab koputajale, ehitatakse kolmel tõendatud põhjusel — seadus nõuab, väravavaht nõuab teiste eest ja võidab ise, riik ehitab ühise ukse — ja neljas põhjus, vabatahtlik neutraalne sundvalik enda vaikeseade vastu, on atlases ikka leidmata; AI mälu seisab täpselt neljanda koha peal. Teiseks: neutraalsusel on kolm osa, mida saab eraldi mõõta — nuppude kuju, klikkide arv ja vastuse hind — ja iga osa rikkumise eest on kuskil juba makstud: CNIL loendas klikke (Google 325 miljonit eurot), Meta maksis vastuse hinna eest (200 miljonit), küpsiste kuju mõõdeti protsendipunktides. Kolmandaks: sundvaliku tulemus aegub nagu astme tõestus — ATT lubamine kasvas igal aastal ja Johnsoni kuulsaima katse vahe kahanes korduses; koputus ei külmuta vastust, inimesed ja rakendused õpivad seda lugema.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Alus: failid 371–376; vastuolu korral kehtib fail 376 DMA arvu, ATT nimetaja ja Gemini lüliti osas.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Koputuse neli põhjust: kolm tõendatud, neljas tühi

**Loogika-tuletus (failide 375–376 näidete pealt):** koputus ehitatakse siis, kui vaikimise hind koputajale ületab koputuse hinna. Hind tuleb kolmest kohast:

| Põhjus | Näide | Kes maksab koputuse eest | Kes teeb vaikimise kalliks |
|---|---|---|---|
| 1. Seadus nõuab | DMA brauseri valikuekraan; GDPR rikkumisest teatamine 72 h; CNIL klikkide loendamine | väravavaht / rikkumise tegija ise | trahv: Meta 200 miljonit, Google 325 miljonit eurot |
| 2. Väravavaht nõuab teiste eest | Apple ATT (App Tracking Transparency, inglise: rakenduste jälgimise läbipaistvus) | rakendused ja reklaamijad, Apple võidab usaldust | platvormi reegel, mitte seadus |
| 3. Riik ehitab ühise ukse | California DROP (Delete Request and Opt-out Platform, inglise: kustutamise ja loobumise platvorm), üle 660 vahendaja, iga 45 päeva tagant | vahendajad, riik kannab koputuse laiali | 200 dollarit taotluse ja päeva kohta |
| 4. Vabatahtlik enda vaikeseade vastu | — leidmata | koputaja ise, ilma sunnita | keegi |

**Fakt (fail 376, revisiooniga):** DMA valikuekraani mõju on 91% iOS-il ja 13% Androidil (novembris 2026 revideeritud tööpaber), mitte 113%/12%; kaks autorit töötavad Mozillas, kes andmed andis. Mehhanism — koputuse ulatus — peab, silt „sõltumatu" ei pea. Allikas: https://www.bez-kabli.pl/en/eu-talks-with-apple-over-how-iphone-browsers-can-change-engines/

**Loogika-tuletus:** neljas rida on atlase kõige ausam rida. See ei ütle, et vabatahtlikku neutraalset sundvalikut ei ole; see ütleb, et otsingud seda ei leidnud ja ainus lähedane näide (Anthropicu hüpikaken) oli eelvalitud lülitiga. Tühi rida on otsingu tulemus, mitte maailma tõestus — sama reegel nagu mujal atlases: absence ei ole lõppvastus, rida jääb lahti ja kontrollkäik otsib teise nurga alt.

**Teooria (kontrollitav, failist 375 edasi):** esimene AI teenus, kes pakub neutraalset sundvalikut mälu ja treeningu kohta, teeb seda kas põhjuse 1 (seadus) või põhjuse 2 (usalduse turundus, nagu Apple) kaudu. Vaadeldavad märgid: kui seadus, loendatakse klikke; kui turundus, avaldatakse valiku tulemused. Põhjuse 4 kaudu tulev näide lükkaks selle teooria ümber ja oleks kuum leid.

## 2. Neutraalsuse kolm osa, igaühel oma mõõt ja oma trahv

**Loogika-tuletus:** sundvalik ei ole neutraalne ainult seepärast, et vaikeseadet ei ole. Kolm osa saavad eraldi katki minna:

1. **Nuppude kuju.** Fakt (fail 375, CHI 2020 / CCS 2019 teiseste kaudu): keeldumise viimine teisele ekraanile tõstis nõusolekut 22–23 protsendipunkti; nõustumise nupu esiletõstmine tõstis mobiilset nõustumist 39,2%-lt 50,8%-le. Anthropicu hüpikaken — suur Accept nupp, lüliti väikeses kirjas — on sama perekond. Allikas: https://dayvoro.com/2026/12/12/why-do-i-always-click-accept-cookies/
2. **Klikkide arv.** Tõenäoline (CNIL otsused teiseste kaudu, fail 375): nõustumine kaks klikki, keeldumine kuus — asümmeetria ise oli rikkumine, käitumise muutust tõestama ei pidanud; trahv septembris 2025 oli 325 miljonit eurot. Allikas: https://consentbrief.eu/articles/six-clicks-to-reject
3. **Vastuse hind.** Fakt (Euroopa Komisjoni DMA aruanne, fail 375): Meta nõusolek-või-maksmine rikkus DMA artiklit 5(2), trahv aprillis 2025 oli 200 miljonit eurot; vähemate andmete valik tuli jaanuaris 2026. Tõenäoline: avatud küsimisel nõustub jälgimisega umbes 2 inimest 10-st, maksmise alternatiiviga umbes 9, kolmanda valikuga valib selle umbes 7. Allikad: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A52026DC0247 ja https://cookiechimp.com/blog/are-consent-or-pay-banners-legal

**Loogika-tuletus:** AI mälu sundvalikule kehtib sama kolmik. Kui „ära mäleta" teeb teenuse aeglasemaks, kallimaks või rumalamaks, on vastuse hind katki, isegi kui nupud on ühesuurused ja klikke ühepalju. Ja Gemini novembri 2026 jagamine (fail 376: ajalugu ja treening eraldi, treeningukast eelvalitud) näitab neljandat, peenemat riket: valik jagatakse kaheks lülitiks, millest teine on eelvalitud — kuju on korras, vaikimine teeb ikka töö. Allikas: https://www.canwetrustai.org/guides/gemini-privacy-settings

**Fakt (õiguslik nimi, fail 373 kaart):** GDPR põhjendus 32 — vaikimine, eelvalitud kastid ja tegevusetus ei ole nõusolek. Seadus keelab nimetada loobumist nõusolekuks, aga ei keela iga loobumisstruktuuri; õiguslik alus otsustab. Allikas: http://data.europa.eu/eli/reg/2016/679/oj/est

## 3. Sundvaliku tulemus aegub

**Fakt (Johnson ja Goldstein 2003 algartikkel, fail 376):** opt-in 42%, opt-out 82%, neutraalne sundvalik 79% (N=161). Allikas: https://www.dangoldstein.com/papers/DefaultsScience.pdf

**Tõenäoline (korduskatse teisese kaudu, fail 376):** Chandrashekar jt 2022: opt-out 73,5% vs opt-in 62,5% — vahe on palju väiksem kui kuulsaimas katses. Allikas: https://rorlabs.io/default-effects-opt-out-what-the-evidence-shows/

**Tõenäoline (mõõtmisfirmad, fail 376):** ATT lubamine kasvas igal aastal — 2021. aasta 11–15%-st 38%-ni näidatute pealt (Adjust 2026 Q1); nimetaja järgi 29% installidest, 13,85% kohe esimese koputuse pealt (Singular 2024 Q2). Apple ise arvu ei avalda. Allikad: https://privacyterms.io/what-percentage-of-users-deny-app-tracking ja https://attrifast.com/blog/mobile-application-tracking

**Fakt (Carroll jt 2009, fail 375):** 401(k) kohustuslik valik tõstis osalemist alguses 28 protsendipunkti opt-in korra vastu; säästumäär, mille sundvalik andis kohe, oleks tavakorras võtnud umbes 30 kuud. Allikas: https://pmc.ncbi.nlm.nih.gov/articles/PMC2798815/

**Loogika-tuletus:** kolm aegumise liiki ühes kohas. Esiteks õpivad inimesed koputust lugema (ATT lubamine kasvab, eelkoputus ja ajastus liigutavad arvu 36%-lt 45%-le). Teiseks õpivad küsijad koputust pehmendama (eelkoputusekraan enne Apple oma). Kolmandaks aegub mõõtmine ise (Johnsoni vahe kahanes korduses; DMA arv kahanes revisioonis 113%-lt 91%-le). See on sama seadus nagu astme aegumine failis 45: tõestatud tulemus vajab kuupäeva, katse nime ja nimetajat, muidu ta valetab vaikides. Kaardiväli, mis sellest tuleb: sundvaliku kaart vajab mõõtmise aega ja nimetajat nagu astme kaart — ATT kaart failis 376 juba kannab nimetajat pealkirjas, see on õige kuju.

## 4. AI mälu seis kolme tegija pealt

**Tõenäoline (fail 376, tegijate lehed teiseste kaudu):** Claude'i mälu vaikimisi sees Free, Pro, Max ja Ultra plaanidel, Team ja Enterprise omaniku otsus, 19.01.2027 lülitub mälu sisse neile, kes ei ole valinud — vaikimine tõlgitakse sees-olekuks kuupäevaga. ChatGPT vestlusajaloo viitamine on EMP-s ja naaberriikides vaikimisi väljas, mujal lülitus automaatselt sisse. Gemini: ajalugu kustub vaikimisi 18 kuu järel, treeningukast eelvalitud. Allikad: https://www.beginnerai.co/guides/what-claude-remembers-and-how-to-turn-it-off/ ja https://memlo.ai/guides/chatgpt-memory-europe ja https://support.google.com/gemini/answer/13594961?hl=en-IN

**Loogika-tuletus:** kolm tegijat, kolm vaikeseadet samale küsimusele, ükski ei küsi neutraalset kohustuslikku valikut. Erinevus ei ole tehnoloogias, vaid selles, kus seadus surub (ChatGPT Euroopas väljas) ja kus ei suru. See on põhjus 1 ja 4 vahe elusalt: kus koputuse hind on seadusega pandud, seal koputatakse; kus ei ole, seal teeb vaikimine töö. Agendikoodi küsimus on sama kuju: kas valik agendi volituse kohta on neutraalne sundvalik või eelvalik, ja kas keegi loendab klikke — algtekst vastab, kui ta loetakse.

## 5. Mis süntees kaardiväljadeks teeb

**Loogika-tuletus:** kolm asja lähevad portaali keelde, üks jääb teooriaks.

- Koputuse põhjus (seadus / väravavaht teiste eest / riigi ühine uks / vabatahtlik) on kaardi väli, mitte ainult tekst — tühi neljas väärtus on aus, kui ta on sõnavaras olemas ja ühelgi kaardil ei ole.
- Neutraalsuse kolm osa (kuju / klikid / vastuse hind) on sundvaliku kaardi kontrollnimekiri; iga osa rike on eraldi märgitav.
- Sundvaliku tulemus kannab mõõtmise aega ja nimetajat nagu aste failis 45.
- Teooria jääb teooriaks: esimene neutraalne AI mälu sundvalik tuleb seaduse või turunduse kaudu, mitte vabatahtlikult.

Selles käigus lisatakse üks sünteesikaart sildiga Loogika-tuletus ilma algallikata (sünteesikaardi põhimõtteline erand nagu varasematel sünteesidel); väljade sõnavara laiendamine jääb järgmise portaali-käigu tööks, et sõnavara ei kasvaks ilma kaartideta, mis seda kasutavad.

## 6. Kaardid ja portaal

`kaardid.json` v342: 1 uus sünteesikaart sildiga Loogika-tuletus (koputuse neli põhjust ja neutraalsuse kolm osa), kokku 658 kaarti, algallikaga 549/658. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-0837.json`, `portaal-prototuup_old_2026-12-25-0837.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; aegumine, teavitamine, logi vs volitus, hinna maksja, neutraalne sundvalik või eelvalik, kas klikke loendatakse, kas kasusaaja mõõdab ise).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus).
3. Kontrollkäik 125 (Eesti Loto Lisa avaandmete päringuga, ACE PDF, NIS2 PDF, ühendkorpus 2025, Anthropicu teade ise, Bloomberg mälu-uuring algallikast).
4. Far-out 109 (neljanda põhjuse otsing teise nurga alt: vabatahtlik neutraalne sundvalik väljaspool AI-d — ühistud, avatud lähtekood, väikesed riigid; ja koputus, mille tulemused avaldatakse).
