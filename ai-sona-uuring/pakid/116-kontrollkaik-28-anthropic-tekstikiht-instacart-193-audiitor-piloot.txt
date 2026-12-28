# Kontrollkäik 28: Anthropicu arvud ei ole ametliku lehe tekstikihis, Instacarti nimetaja on 193 mitte 400, audiitor on piloot mitte eeltrükk

**Lühidalt (short first):** Faili 115 järjekorra 3. punkt, 2026-12-17 09:14 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis eelnõu tausta ja kriitika, ametlikku stenogrammi ega tähtaega ei andnud. Punkt 2 (TI-Hüppe tulemused) ei liikunud: TI-Hüppe enda leht ütleb ikka, et umbes 9 000 õpilase uuringu tulemused on oodata 2026. aasta lõpus. **Kontrolli tulemus:** ükski pealkirja-arv ei kukkunud, aga kolm tähendust parandusid. Anthropicu 11,4 miljonit / 398 000 / 42 000 on mitme teisese allika järgi ametlikust Transparency Hubist, kuid ametliku lehe tekstikiht neid arve ei näita — läbipaistvuse arvud ise on nähtavuse probleem, silt jääb Tõenäoliseks. Instacarti uuringus värvati 437 ostlejat, analüüsiti 193 kvaliteetset esitust; 13 protsenti on keskmine vahe katsetatud kaupade seas, korvi vahe on umbes 7 protsenti ja 1 200 dollari aastaekstrapolatsiooni nimetas ettevõte eksitavaks. AI-audiitor ei ole eeltrükk, vaid Free Systems Substacki piloot 15.10.2026, ja 95 protsendi sihi parim mudel ei ole sama mis 99 protsendi sihi parim.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Anthropic: ametlik leht olemas, arvud tekstikihis puuduvad

**Fakt:** Anthropicu ametlik leht *System Trust and Reporting* (süsteemi usaldus ja aruandlus) on olemas, viimati uuendatud 23.07.2026, ja ütleb, et keelatud kasutajad võivad esitada kaebuse (appeals). Lehe tekstikiht loetleb aruandeperioodid kuni 2025. aasta teise pooleni; 2026. aasta esimese poole arve 11,4 miljonit keelatud kontot, 398 000 kaebust ja 42 000 tühistamist tekstikiht ei näita. **Tõenäoline:** need kolm arvu on ametlikud, sest mitu sõltumatut teisesest allikat viitab samale lehele ja samale uuenduskuupäevale ning üks neist ütleb, et luges arvud ametlikult lehelt 16.11.2026. Silt ei tõuse Faktiks enne, kui arv on algallikas enda silmaga loetud.

**Fakt:** eelmise poole võrdlus teiseste allikate järgi: 2025. aasta teisel poolel 1,45 miljonit keeldu, 52 000 kaebust, 1 700 tühistamist ehk 3,3 protsenti kaebustest; 2026. aasta esimesel poolel 10,6 protsenti. Keeldude arv kasvas umbes kaheksa korda, tühistamismäär kaebajate seas umbes kolm korda. **Loogika-tuletus:** kas automaatne värav muutus karmimaks ja ekslikumaks, või muutus kaebajate koosseis — arvud üksi ei ütle. Põhjuse jaotust aruanne ei avalda, tagasilükatud ja ootel kaebusi ei loendata, seega 100 miinus 10,6 ei ole tagasilükkamismäär. Väljad: tingimus — kontod, mitte inimesed; vea osa — osaline, ainult kaebajate seas; nimetaja tekib — süsteemi väljundist ja kaebaja valikust; vea nähtavus — sündmus ilma põhjenduseta; tõendi liik — käitaja ütlus, algallika tekstikiht arve ei kanna.

**Loogika-tuletus:** see on faili 115 nähtavuse teema puhtaim näide käitaja enda kohta: sündmus (keeld) on nähtav, põhjendus ei ole, ja isegi koondarvude nähtavus sõltub sellest, kas lugeja näeb lehe pildi- või tekstikihti. Läbipaistvus ei ole üks omadus, vaid kihtide kaupa.

## 2. Instacart: 437 värvatud, 193 analüüsitud, tunnistus osaliselt mõõtmisega kooskõlas

**Fakt:** algallikas on Groundwork Collaborative'i, Consumer Reportsi ja More Perfect Unioni uuring *Same Cart, Different Price* (sama korv, eri hind), 09.12.2025. Värvati 437 ostlejat neljas linnas, analüüsiti 193 kvaliteetset esitust. Faili 115 „umbes 400 ostleja" on värvatute, mitte analüüsitute arv — nimetaja parandus nähtavalt. **Fakt:** 74 protsenti kaupadest oli mitme hinnaga; katsetatud kaupade seas oli madalaima ja kõrgeima hinna keskmine vahe 13 protsenti, suurim 23 protsenti; sama korvi kogusumma vahe oli keskmiselt umbes 7 protsenti.

**Fakt:** ettevõtte tunnistus 22.12.2025: katsed olid randomiseeritud A/B katsed, ei põhinenud isikuandmetel, demograafial ega ostukäitumisel, osales umbes 10 jaemüüjat ja kõik hinnakatsed lõpetati kohe. Ettevõte nimetas 1 200 dollari aastakulu ekstrapolatsiooni eksitavaks. **Fakt:** uuringu enda regressioonid ei leidnud demograafia ega kasutuse olulist seost hindadega — tunnistuse randomiseerituse osa on mõõtmisega kooskõlas, mitte ainult väide. **Loogika-tuletus:** tunnistus ei ole alati asendaja vea osale (fail 114): siin tunnistus ja mõõtmine kontrollivad teineteist. Mis jääb tunnistuse tasemele, on kavatsus ja isikuandmete kasutamata jätmine tulevikus; mis on mõõdetud, on hinna vahe ja selle demograafiline sõltumatus.

Väljad: tingimus — sama kaup, sama pood, sama hetk, eri ostlejad; vea osa — osaline, vahe mõõdetud, põhjus tunnistusega osaliselt kinnitatud; nimetaja tekib — käitaja valikust (katse disain) ja uurija valikust (193 kvaliteetset); vea nähtavus — sündmus ilma põhjenduseta ostlejale, põhjendus avalikustati alles uuringu järel; tõendi liik — juhtumiuuring ja käitaja tunnistus koos, esimene tunnistuse kaart atlases.

## 3. AI-audiitor: piloot Substackis, mudel vahetub sihi järgi

**Tõenäoline:** algallikas on Andy Halli ja Dan Thompsoni piloot Free Systems Substackis 15.10.2026, isiklik seisukoht, mitte tööandja oma; otsing algpostitust ennast ei andnud, arvud on mitme teisese kokkuvõtte kaudu kooskõlalised. Faili 115 „eeltrükk teisese kaudu" parandus: tõendi liik on pilootblogi, mitte eeltrükk. **Fakt teiseste järgi:** R-Judge võrdlusbaasis on 270 turvalist kirjet; 99 protsendi tabamissihi juures oli parim GPT-6 Astra 15,1 protsendi valehäirega, Gemini 3.8 Flash samal sihil 81 protsenti; 95 protsendi sihi juures oli parim Gemini 3.8 Flash alla 4 protsendi. Faili 115 lause „95 protsendi sihi juures oli valehäire alla 4 protsendi" jätab ütlemata, et parim mudel vahetub — parandus nähtavalt.

**Tõenäoline:** piloodi enda piirid teiseste järgi: tasuhäkkimise juhtumeid ainult 47, üks juhtum nihutab määra umbes kaks protsendipunkti; saboteerimise sildid enamasti sünteetilised; kaks mudelit keeldusid hindamisest ja jäeti välja. Autori järeldus: audiitor sobib vigade sageduse hindamiseks, mitte nullmöödalaskmise turvakontrolliks. **Loogika-tuletus:** 15,1 protsenti on valehäire turvaliste kirjete nimetajas valitud sihi juures; siht on käitaja valik, seega vea osa ei ole mudeli omadus üksi, vaid mudeli ja sihi paar.

## 4. Tunnistuse ja hagi kaardid üle vaadatud

**Fakt:** `kaardid.json` v80-s on tõendi liik „käitaja tunnistus" sõnavaras olemas, aga ühtegi kaarti selle liigiga ei olnud; „hagi väide" on üks kaart (Mobley v. Workday, silt Tõenäoline). See käik lisab esimese tunnistuse kaardi (Instacart) ja Anthropicu kaebuste kaardi sildiga Tõenäoline. **Loogika-tuletus:** sõnavara väärtus ilma kaardita on sama tühi lahter nagu „põhjendus ilma sündmuseta" — atlas loendab tühje lahtreid ka enda skeemis.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v81: 183 kaarti, värav 158/183, kaks uut kaarti (Anthropicu kaebused sildiga Tõenäoline ametliku lehe lingiga, Instacarti hinnakatsed sildiga Fakt algallika lingiga), vana koopia alles, portaal uuesti ehitatud.

## Kuumad leiud sellest käigust

1. **Fakt:** Anthropicu ametliku läbipaistvuslehe tekstikiht ei näita 2026. aasta esimese poole arve, kuigi leht on uuendatud 23.07.2026. Miks oluline: nähtavus on kihiline ka käitaja enda aruandes; silt jääb Tõenäoliseks, kuni arv on algallikas loetud.
2. **Fakt:** Instacarti nimetaja on 193 analüüsitud esitust 437 värvatust ja korvi vahe on umbes 7 protsenti, mitte 13. Miks oluline: pealkirja-arv jääb, nimetaja ja tähendus paranduvad — kontrollkäikude seadus pidas jälle.
3. **Fakt:** uuringu regressioonid ei leidnud hindade demograafilist seost, mis toetab ettevõtte randomiseerituse tunnistust. Miks oluline: tunnistus ja mõõtmine saavad teineteist kontrollida, tunnistus ei ole alati asendaja.
4. **Tõenäoline:** audiitori 95 ja 99 protsendi sihi parim mudel on erinev ja 99 protsendi sihil kukub teine mudel 81 protsendi valehäireni. Miks oluline: vea osa kuulub mudeli ja sihi paarile, mitte mudelile üksi.

## Järgmine järjekord (uuendatud 2026-12-17 09:14 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus, vea osa, nimetaja tekkimine, nähtavus, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Süntees 27** — tühi lahter struktuurina, kaebusnimetaja, mõõtja viga, nähtavuse kihilisus.
4. **Far-out 28** — uued nurgad väljadega kohe, tunnistuse ja mõõtmise kooskõla otsides.

## Allikad (kontrollitud 2026-12-17 browser.search ja browser.open abil)

- Anthropicu ametlik leht: https://www.anthropic.com/transparency/system-trust-reporting
- Anthropicu arvud teiseste kaudu: https://pureip.app/articles/claude-ban-transparency-data/en/ ja https://we0.ai/articles/claude-account-bans-11-4m-accounts-398k-a-4eb0e9e5
- Instacarti uuringu algallikas: https://groundworkcollaborative.org/work/instacart/ ja https://www.consumerreports.org/money/questionable-business-practices/instacart-ai-pricing-experiment-inflating-grocery-bills-a1142182490/
- Instacarti tunnistus teiseste kaudu: https://case-studies.ai/case-studies/customer-engagement/CE-031-ai-grocery-price-testing-instacart/
- AI-audiitori piloot teiseste kaudu: https://magica.com/news/gpt-6-astra-ai-audit-false-alarms ja https://agentbeam.com/blog/andy-hall-ai-auditors-false-alarms-free-systems
- TI-Hüpe, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-17 09:14 EET käik, Muse. Fail lisandus, `kaardid.json` v81 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 116. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
