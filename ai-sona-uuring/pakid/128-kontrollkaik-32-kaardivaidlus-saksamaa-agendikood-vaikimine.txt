# Kontrollkäik 32: kaardivaidluse kell seob panka mitte kauplejat, Saksamaa pöörab vaikimise vaikeseadeks, agendikood läbis kooskõlastuse vaikimisega

**Lühidalt (short first):** Faili 127 järjekorra 3. punkt, 2026-12-17 18:01 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE I lugemine lõpetati 16.12.2026 (Riigikogu ametlik teade: tagasilükkamise ettepanek 12 poolt, 28 vastu), aga stenogramm ja muudatusettepanekute tähtaeg on ikka leidmata; vaikimisi kehtib kodukorra § 99 kümme tööpäeva. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused ikka avaldamata, Cedefopi järgi oodatud 2026 lõpuks. **Kontrollkäik 32 parandused:** kaardivaidluse 30/45 päeva seob panka (acquirer), mitte kauplejat — kaupleja tegelik aken on töötlejast sõltuvalt 7–21 päeva, mitte faili 127 „9–20". Saksamaa ei ole enam vaikimise erandi riik: valitsuskabinet kiitis 09.12.2026 heaks eelnõu, mis teeb Genehmigungsfiktion (loetav luba) vaikeseadeks, kolm kuud, pluss ühe kuu täielikkuse fiktsioon ja KI-otsuste õiguslik alus. Eesti kooskõlastuse agendiküsimus sai vastuse elust: agendikoodi eelnõu ise läbis oktoobri kooskõlastuse vaikimisega — tähtajaks 22.10.2026 kiitis heaks ainult Riigikantselei, ükski ministeerium ei vastanud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Vastuolu korral failiga 127 kehtib see fail.

## 1. Kaardivaidlus: kell seob panka, kaupleja aken on lühem ja töötleja oma

**Fakt:** Visa Core Rules ja Visa Product and Service Rules (18.04.2026 väljaanne) ning Mastercard Chargeback Guide, Merchant Edition (19.05.2026) kokkuvõtete järgi: mõlemad võrgud loevad vaikimise nõustumise­ks — etapi tähtaja mööda lasknud pool kaotab sõltumata asja sisust. Visa 30 kalendripäeva ja Mastercard 45 kalendripäeva on **panga** (acquirer, kaupleja pank) tähtajad: Visa puhul Dispute Response või eelvahekohtu katse Dispute Processing Date (vaidluse töötlemise kuupäev) arvestuses, Mastercardil second presentment (teine esitus) chargebacki arvelduskuupäevast. **Parandus failile 127:** fail ütles „kaupleja vastuse aken on Visa puhul 30 ja Mastercardil 45 kalendripäeva" — õige omanik on pank, kaupleja aken on töötleja lepinguline ja lühem: Stripe ja Shopify Payments 7–21 päeva, Adyen Visa puhul 9 või 18 päeva ja Mastercardil 40, Checkout.com 20, American Express kauplejale 20 päeva. Faili 127 „9–20 päeva" vahemik oli seega kitsas mõlemast otsast: tegelik vahemik on 7–40 päeva töötleja järgi.

**Loogika-tuletus:** kella omanik on siin kolmekordne: võrk seab ülempiiri pangale, pank lõikab oma aja maha, kauplejale jääb jääk. Vaikimine on kaotus igal lülil, aga iga lüli näeb erinevat kella. See on Hispaania ahela (fail 127) äriline kaksik täpsemalt: seal vahetus omanik lüli kaupa, siin vahetub ka tähtaja pikkus. **Silt jääb Tõenäoliseks:** algreeglid ise on ikka lugemata, loetud on reeglistikele viitavad kokkuvõtted; auaste tõusis, sest kokkuvõtted nimetavad väljaande kuupäeva ja loendamisreegli (töötlemise kuupäeva ennast ei loeta päevaks).

## 2. Saksamaa: erandist saab vaikeseade, koos täielikkuse fiktsiooniga

**Fakt:** kehtiv Verwaltungsverfahrensgesetz (haldusmenetluse seadus, VwVfG) § 42a: Genehmigungsfiktion (loetav luba) kehtib ainult siis, kui eriseadus seda korraldab, tähtaeg üldjuhul kolm kuud täielike dokumentide saabumisest, ühekordne pikendamine põhjendusega. **Fakt:** Bundesministerium des Innern (siseministeerium, BMI) eelnõu „Gesetz zur Fortentwicklung des Verwaltungsverfahrensgesetzes" (haldusmenetluse seaduse edasiarendamise seadus) kiideti valitsuskabinetis heaks 09.12.2026: reegel pööratakse ümber — luba loetakse kolme kuu möödudes antuks, kui eriseadus teisiti ei ütle; uus Vollständigkeitsfiktion (täielikkuse fiktsioon, §§ 42a–42b): dokumendid loetakse ühe kuu möödudes täielikuks, kui ametkond puudusi ei nõua; paralleelselt § 35a KI-otsuste (künstliche Intelligenz, tehisintellekt) õiguslik alus soodsatele haldusaktidele. Eelnõu ei ole veel seadus: Bundestag ja Bundesrat ees, jõustumise kuupäeva valitsus ei nimeta; Bundesrechtsanwaltskammer (advokatuur, BRAK) kritiseerib fiktsioone oma seisukohas 76/2026. BMI hinnang säästule 226 miljonit eurot aastas on tegija arv.

**Parandus failile 127:** faili 127 § 7 „Saksamaa ainult eriseaduse korral" on kehtiva õiguse kohta õige, aga üheksa päeva vana eelnõu pöörab selle juba ümber — atlas jäi maailmast maha, mitte ei eksinud. **Loogika-tuletus:** täielikkuse fiktsioon on kella alguse omaniku küsimuse seadusandlik vastus (fail 126): Prantsusmaa lahendas alguse kahe kella algusega (fail 127), Saksamaa lahendab teiseks vaikimiseks — ametkond, kes dokumentide puudusest vaikib, kaotab õiguse algust nihutada. Vaikimine vaikimise sees, nagu fail 124 Saksamaa eelnõu kohta juba märkis, nüüd algallikast kinnitatud. **Teooria:** vaikeseade riikide nimekiri (Prantsusmaa, Hispaania) kasvab Saksamaa võrra ja erandi riikideks jäävad need, kes vaikimise õiguse peab taotleja välja võitlema — Eesti nende seas, välja arvatud kooskõlastus.

## 3. Eesti kooskõlastuse agendiküsimus: vastus on agendikood ise

**Tõenäoline:** agendikoodi eelnõu oktoobri 2026 kooskõlastusringis: tähtajaks 22.10.2026 kiitis heaks ainult Riigikantselei (Government Office), ükski ministeerium ei vastanud; ERR-i kajastuse järgi ei kiitnud ükski ministeerium eelnõu heaks. Eesti valitsuse töökorra järgi loetakse kooskõlastusel vaikimine üldjuhul nõusolekuks. Cybernetica 11-leheküljeline tagasiside soovitas eelnõu sellisel kujul mitte kooskõlastada ja palus riskianalüüsi; Andmekaitse Inspektsioon vastas 22.10.2026, et koodi ja isiku sideme registreerimine ei tõenda volitust konkreetseks toiminguks. Vastus Cyberneticale oli kriitiku kokkuvõttes „teadmiseks võetud ja selgitatud", turvalisust hindab hiljem RIA. Allikad on teisesed (ERR-i kajastavad kokkuvõtted ja kriitiku postitus), kooskõlastuse algdokumente lugemata, seega silt Tõenäoline.

**Loogika-tuletus:** faili 127 küsimus „agent küsib kooskõlastust, teine süsteem vaikib, nõusolek tekib — kes vastutab" ei ole tulevik: agendikoodi seadus ise sündis vaikimisega antud kooskõlastustest. Vaikijad olid ministeeriumid, kell oli ministeeriumi enda seatud ja kasu sai eelnõu. Kui agentide kooskõlastused hakkavad samamoodi vaikimisega tekkima, on vastutuse auk juba seaduse sünnis olemas, mitte agendi lisatud. **Teooria:** vaikimise tähendus ei sõltu vaikijast, vaid sellest, kes kella algust tõestada saab (fail 127) — kooskõlastuse puhul tõestab algust see, kes tähtaja seadis, ja vaikija ei saa pärast öelda, et ta ei nõustunud.

## 4. ACA-Europe Hollandi märge: positiivne mudel ei ole Hollandi üldine vaikimine

**Tõenäoline:** fail 127 tõi ACA-Europe 2023 üldraporti väite, et positiivne mudel on üldpõhimõttena Prantsusmaal, Itaalias, Hollandis ja Hispaanias. Hollandi Awb üldist vaikimise tähendust ei anna (fail 127 § 2: dwangsom ehk sunniraha 23–45 eurot päevas kuni 1 442 euroni, kell taotleja kirjast). **Loogika-tuletus:** ACA loend liigitab Hollandit ilmselt valdkondlike lex silencio positivo (positiivse vaikimise seadus) reeglite järgi, mitte üldise vaikeseade järgi; atlase jaoks on Holland hinna masin, mitte tähenduse masin, ja ACA rida tuleb portaalis selle märkega lugeda. Algraporti Hollandi peatükk lugemata, seega parandus on Tõenäoline, mitte Fakt.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v93: 2 uut kaarti algallikaga (Saksamaa Genehmigungsfiktion eelnõu 09.12.2026, agendikoodi kooskõlastuse vaikimine), kaardivaidluse parandus ainult tekstis (eraldi kaarti ei ole), 203 kaarti, värav 174/203. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-1801.json` ja `portaal-prototuup_old_2026-12-17-1801.html` alles.

## Kuumad leiud sellest käigust

1. **Tõenäoline:** agendikoodi eelnõu läbis kooskõlastuse vaikimisega — tähtajaks 22.10.2026 kiitis heaks ainult Riigikantselei, ükski ministeerium ei vastanud. Miks oluline: agentide vaikimise vastutuse auk on seaduse sünnis, mitte agendi lisatud.
2. **Fakt:** Saksamaa kabinet kiitis 09.12.2026 heaks eelnõu, mis teeb loetava loa vaikeseadeks (kolm kuud) pluss ühe kuu täielikkuse fiktsiooni ja KI-otsuste aluse. Miks oluline: erandi riigist saab vaikeseade riik ja kella alguse vaidlus lahendatakse teise vaikimisega.
3. **Fakt:** kaardivaidluse 30/45 päeva seob panka, kauplejale jääb töötlejast sõltuvalt 7–40 päeva. Miks oluline: vaikimise kell on ahel, kus iga lüli näeb erinevat tähtaega.
4. **Loogika-tuletus:** vaikimise maailma piir ei jookse riikide, vaid vaikeseade ja erandi vahel — ja piir liigub praegu Saksamaa eelnõuga.

## Järgmine järjekord (uuendatud 2026-12-17 18:01 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõpetati 16.12.2026 ametliku teate järgi, tähtaeg leidmata, vaikimisi 10 tööpäeva.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Süntees 31** — vaikimise masinad kõrvuti: tähendus, hind, ahel, vaikeseade ja erand, Saksamaa pööre ja Eesti kooskõlastus samas tabelis.
4. **Far-out 32** — vaikimise masin väljaspool õigust ja panka: platvormi vaikimine, mudeli vaikimine.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood I lugemine lõpetati, 12 vs 28: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/
- Kodukorra § 99 kümme tööpäeva: https://veebiarhiiv.digar.ee/a/20251210214758mp_/https://www.riigiteataja.ee/akt/101112012009.pdf
- TI-Hüpe tulemused 2026 lõpuks, avaldamata: https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education
- Kaardivaidluse kellad reeglistike kokkuvõtetest: https://pulsecrm.com/blog/visa-mastercard-dispute-chargeback-time-limits-merchant-teams/ ja https://www.chargemont.com/processors/dispute-response-time-limits ja https://paykings.com/blog/chargeback-time-limits/
- VwVfG § 42a kehtiv tekst: https://www.gesetze-im-internet.de/vwvfg/__42a.html
- Saksamaa eelnõu kabinetis 09.12.2026, ametlik: https://bmds.bund.de/aktuelles/aktuelle-meldungen/detail/schneller-digitaler-ki-gestuetzt-bundeskabinett-modernisiert-verwaltungsverfahren
- BRAK kriitika: https://www.brak.de/newsroom/news/reform-des-vwvfg-antrag-im-zweifel-genehmigt-brak-uebt-kritik/
- Agendikoodi kooskõlastuse vaikimine, teisesed: https://complexdiscovery.com/estonias-ai-agent-register-would-link-a-code-to-a-person-and-state-watchdogs-ask-what-that-proves/ ja https://peopleofinternet.com/articles/estonia-s-optional-agent-code-solves-a-liability-problem.html
- Cybernetica vastus „teadmiseks võetud", kriitiku kokkuvõte: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX

*Uuendatud: 2026-12-17 18:01 EET käik, Muse. Fail lisandus, `kaardid.json` v93 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
