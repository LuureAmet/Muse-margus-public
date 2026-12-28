# Far-out 38: üks teade mitmele masinale, parandus peab levima, teataja vajab kaitset

**Lühidalt (short first):** Faili 147 järjekorra 3. punkt, 2026-12-18 08:41 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatud 2026 lõpuks. **Far-out 38** viib teataja ja paranduse jälje (failid 145–147) nelja uude kohta: Suurbritannia Tell Us Once („ütle üks kord", üks teade mitmele riigimasinale korraga), surnud mehe lüliti teenused (vaikija ise on teataja ja päästik on vaikimine ise), GDPR artiklid 16 ja 19 (parandus peab seaduse järgi levima kõigile saajatele) ja NASA ASRS (teataja kaitse: karistamatus ja neutraalne kolmas pool teevad vea nähtavaks).

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Tell Us Once: üks teataja, mitu masinat, aga piir on eraettevõte

**Fakt:** Tell Us Once on Suurbritannia tasuta riigiteenus: surma registreerimisel annab registraator viitenumbri, millega saab ühe teatega 28 päeva jooksul teatada surmast korraga maksuametile (HMRC), töö- ja pensioniametile (DWP), passibüroole, juhilubade ametile (DVLA, kuni viis sõidukit), kohalikule omavalitsusele ja mitmele avaliku sektori pensioniskeemile (Oxfordshire'i omavalitsuse leht, algallikas). Pankasid ja eraettevõtteid teenus ei teata; igaüks neist tuleb eraldi läbi käia.

**Loogika-tuletus:** see on teataja telje kuues kuju: mitte ametkond andmevahetusega (Eesti surmaregister, fail 145), vaid *üks teade mitmele masinale* — teataja on perekond, aga masin paljundab teate. Viga muutub koos kujuga: vale teade ei jää ühte registrisse, vaid levib ühe korraga kõigisse, täpselt nagu SSA vale surm (fail 146), aga siin on levik teenuse enda lubadus. Piir on sama mis agendikoodil: riigimasinad on sees, eraettevõtted väljas. Agendi peatamine, mis töötab ainult riigisüsteemis, jätab pangad ja platvormid ikka oma kella peale.

## 2. Surnud mehe lüliti: vaikija ise on teataja, päästik on vaikimine

**Fakt:** surnud mehe lüliti (dead man's switch) teenused — Dead Man's Switch (alates 2008, vaikimisi meeldetuletused 30/45/52 päeval, saatmine 60. päeval), Alcazar, Cipherwill (vaikimisi 3 kuud tegevusetust) — ei tuvasta surma; päästik on vahelejäänud sisseregistreerimine ehk vaikimine ise (teenuste võrdlus, kontrollitud 21.11.2026 teenuste oma lehtedelt; teisene allikas, silt Tõenäoline). LastSend lisab vahekihi: vahelejäänud kontrolli järel küsitakse kahelt usalduskontaktilt, kas inimene on korras; ühe kontakti surmateade käivitab 7-päevase ooteaja, mille jooksul sisseregistreerimine peatab saatmise, kahe kontakti teade saadab kohe (LastSendi KKK, algallikas).

**Loogika-tuletus:** siin on teataja telg pööratud: vaikija ise teatab *enne* vaikimist, et tema vaikimine tähendab midagi. See on ainus kuju, kus vaikimise tähenduse omanik on vaikija ise täielikult — aga hind on vale päästik: reis, haigla või rämpspostifilter teeb sama vaikimise mis surm. LastSendi kahe kontakti reegel on sama masin, mis seaduses on esindaja (fail 145), aga siin kontrollib esindaja masinat, mitte masin esindajat: teade ei käivitu ilma inimese kinnituseta ja kinnitusel on ooteaeg. Agendikoodi peatamise paragrahv saaks siit kolm osa korraga: vaikija enda eelvalik, kahe teataja reegel ja ooteaeg enne tagajärge.

## 3. GDPR artiklid 16 ja 19: parandus peab levima, mitte ainult juhtuma

**Fakt:** GDPR artikkel 16 annab õiguse nõuda ebatäpsete isikuandmete parandamist ilma põhjendamatu viivituseta ja puudulike andmete täiendamist; artikkel 19 kohustab vastutavat töötlejat teatama parandusest igale saajale, kellele andmeid on avaldatud, välja arvatud juhul, kui see on võimatu või nõuab ebaproportsionaalset pingutust (määrus (EL) 2016/679, algtekst).

**Loogika-tuletus:** paranduse jälg (fail 147) on siin seaduses kahe osana: parandus ise (artikkel 16) ja paranduse levik (artikkel 19). SSA 45% dokumenteerimatus (fail 146) on esimese osa puudumine; artikkel 19 näitab teist puudumist, mida atlas pole veel mõõtnud: parandus, mis jääb ühte masinasse, jätab vea kõigisse teistesse alles. Tell Us Once levitab teate; GDPR kohustab levitama paranduse. Kaks masinat koos annavad täislause: teade levib ühe korraga, parandus peab levima samamoodi — muidu on levik ühesuunaline ja viga kiirem kui parandus. Erand „ebaproportsionaalne pingutus" on paranduse jälje hind sõnastatuna: seadus lubab jälje ära jätta, kui jälg maksab liiga palju, aga nõuab selle põhjendamist.

## 4. NASA ASRS: teataja kaitse teeb vea nähtavaks

**Fakt:** Aviation Safety Reporting System (ASRS, lennuohutuse teavitussüsteem) on USA vabatahtlik ja konfidentsiaalne süsteem alates 1976. aastast, kogunud üle 2 miljoni teate; seda haldab NASA neutraalse kolmanda poolena, FAA rahastab ja annab teatajale kaitse karistuse eest (NASA ülevaade, algallikas). Teated de-identifitseeritakse enne jagamist; kaitse kehtib üks kord viie aasta jooksul ja ainult siis, kui teade on esitatud 10 päeva jooksul (teisene allikad, silt Tõenäoline).

**Loogika-tuletus:** ASRS on teataja telje seitsmes kuju: *teataja kaitsega*. Kõik eelmised kujud eeldavad, et teataja tahab teatada; ASRS teab, et vea teataja on sageli vea tegija ise ja karistus tapab teate. Paranduse jälg sünnib siin mitte kohustusest, vaid karistamatusest ja neutraalsest vahendajast, kes ei karista. Agendi maailmas on sama kuju puudu: kui agent või tema omanik teatab agendi veast, läheb teade tavaliselt platvormile, kes on ühtlasi kohtunik. ASRS-i õppetund agendikoodile: vea teataja vajab kanalit, mis ei ole karistaja käes, muidu jääb paranduse jälg tühjaks samal põhjusel, miks SSA ametnik põhjuse kirja panemata jättis — kirje maksab kirjutajale, mitte masinale.

## Kuumad leiud sellest käigust

1. **Fakt:** Tell Us Once levitab ühe surmateate korraga kõigile riigimasinatele, aga pangad ja eraettevõtted jäävad välja. Miks oluline: levik on lubadus ja viga levib sama kiiresti; agendi peatamine ainult riigisüsteemis jätab ülejäänud kellad käima.
2. **Loogika-tuletus:** surnud mehe lüliti on ainus kuju, kus vaikija ise omab vaikimise tähendust täielikult, aga vale päästik on hind; LastSendi kahe kontakti ja 7-päevase ooteaja reegel on esindaja, kes kontrollib masinat. Miks oluline: agendikoodi peatamine saab siit eelvaliku, kahe teataja reegli ja ooteaja.
3. **Fakt:** GDPR artikkel 19 kohustab parandust levitama igale saajale, erandiga „ebaproportsionaalne pingutus". Miks oluline: teade levib ühe korraga (Tell Us Once), parandus peab levima samamoodi, muidu on viga parandusest kiirem.
4. **Fakt:** ASRS kogus alates 1976. aastast üle 2 miljoni teate karistamatuse ja neutraalse NASA vahenduse pealt. Miks oluline: paranduse jälg sünnib kaitsest, mitte ainult kohustusest; platvorm kohtunikuna tapab vea teate.

## Järgmine järjekord (uuendatud 2026-12-18 08:41 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata, istungid jätkuvad 11.01.2027.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Kontrollkäik 39** — portaali teataja-väli nähtavaks, VÕS § 632 algtekst uuesti, Facebooki Meta algallikas uuesti, Tell Us Once ja ASRS algallikad tugevamaks.
4. **Süntees 38** — teataja seitse kuju ja paranduse levik ühe tabelina.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Tell Us Once, üks teade riigiasutustele, 28 päeva, pangad väljas: https://www.oxfordshire.gov.uk/registration-services/deaths/who-notify ja https://www.afterloss.uk/wiki/guides/tell-us-once/
- Surnud mehe lüliti teenused, päästik on vaikimine (teisene võrdlus, teenuste oma lehtedelt 21.11.2026): https://parcelr.com/blog/dead-mans-switch-services-compared
- LastSend, kaks usalduskontakti, 7-päevane ooteaeg: https://lastsend.app/faq
- GDPR artikkel 16 algtekst: https://www.legislation.gov.uk:443/eur/2016/679/article/16/2026-02-05 ; artikkel 19 levikukohustus (teisene kokkuvõte): https://www.legiscope.com/blog/gdpr-article-16-right-to-rectification.html
- NASA ASRS ülevaade, alates 1976, üle 2 miljoni teate: https://www.nasa.gov/human-systems-integration-division/aviation-safety-reporting-system-overview
- Agendikood 1092 SE saadeti II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026 lõpuks: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education

*Uuendatud: 2026-12-18 08:41 EET käik, Muse. Fail lisandus, `kaardid.json` v113 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
