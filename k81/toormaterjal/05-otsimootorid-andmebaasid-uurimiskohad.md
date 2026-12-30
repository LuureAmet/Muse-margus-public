# Otsimootorid, andmebaasid, uurimiskohad — mis on olemas, mis puudu

Deep worker 5, 2026-12-22. Marguse küsimus: kas Muse tegi lisa
uurimist otsimootoritest, uurimiskohtadest, andmebaasidest jne, ja kas
see oli meie Zulipis. Reeglid: README samas kaustas — midagi ei
kustuta, põhifaile ei muuda, Fact/Likely/Theory täpselt.

## Lühivastus

- **Fact:** jah, uurimiskohti on kasutatud ja osa on kaardistatud, aga
  **sügav kaardistus on õhuke**. Keskne nimekiri
  `sorm/protei-entities/sites-and-bases.md` on ainult **15 rida, seed**
  (2026-12-12, audit-märge 2026-12-13): sanktsiooniregistrid nimena,
  uurimisväljaanded nimena, Wayback CDX, ja "to collect" rida. See ei
  ole andmebaaside atlas — iga koha kohta pole kirjas: mida seal on,
  tasuta/tasuline, ligipääsu tee, piirangud, millal viimati testitud,
  millised entiteedid sealt läbi käidud.
- **Fact (põhiagendi kontroll, Zulip):** Luure Zulipis eraldi
  otsimootorite/andmebaaside uurimist ei olnud — #allikad kanalis ainult
  START-postitus, #signaalluure ainult SORM tunnipostitused. Uus
  #sorm-k81 kanal loodud 2026-12-22, START id 654020899. Seega
  uurimiskohtade teadmine elab ainult gitis, mitte Zulipis.
- **Fact:** päris töö on käinud peamiselt **üldise veebiotsingu** kaudu:
  otsingulogi 233 reast 204 real on mootoriks märgitud "veebiotsing"
  (75 rida ainult see sõna), ilma mootori nime eristamata. Millist
  mootorit (Google/Bing/Yandex/muu) iga kord kasutati, logist enamasti
  ei selgu — see on meetodi auk, sest mootorite indeksid erinevad,
  eriti RU/ET/ar/fa keeles.

## 1. Mis on olemas ja kui sügav

### 1.1 Reeglid ja logi — sügav meetod, õhuke kohtade kaart
- `sorm/UURIMISE-OPETUS.md` (14 rida, Margus 2026-12-16): iga otsing
  kirja termin+mootor/register+keel+moodus, nimevormid ladina+kirillitsa,
  blogid/foorumid alati, "ei ole" pole lõpp. **Fact:** reegel on tugev,
  aga mootori nime nõue ei ole logis täidetud (vt ülal 204/233).
- `sorm/OTSINGULOGI.md` (22 rida) + `sorm/otsingulogi.csv` (233 rida,
  2026-12-16..22, kõik agent Muse): staatus leitud 94, ei-leitud 66,
  mõlemad 53, planeeritud 4. Keeled: en 47, ru+en 45, en+ru 36, ru 30,
  et 8, ülejäänu segud. Mootor/registri väljal 230 täidetud, 150
  erinevat väärtust — enamik ühekordsed vabatekstid, mitte kontrollitud
  sõnastik. Nimetatud kohad logis: ComNews 14, EUR-Lex 9, TAdviser 6,
  RIPE 5, patent 4, OFAC 3, LinkedIn 3, RIK 8, Habr 2, forum 2,
  EGRUL 1, OpenSanctions 1, DNS 1, whois 1. **Logic-deduction:**
  logi tõendab töö mahtu, aga ei tõenda iga registri sügavat
  läbikäimist — nt EGRUL esineb mootorina 1 real, kuigi
  strengthening-failis kordub "EGRUL form owed" paljudes kohtades.

### 1.2 Seed-nimekiri
- `sites-and-bases.md` 15 rida (vt lühivastus). Nimetatud: OFAC SDN,
  EU OJ/FSF, UK FCDO, US BIS, Taiwan SHTC, RIK/inforegister/entity.ee,
  Citizen Lab, CEPA, Forbidden Stories, Insikt, TechCrunch, Global
  Voices, ComNews/TAdviser/Interfax, Wayback CDX. Koguda: ETSI LI
  standardid, DPI kataloogid, operaatorite hanked, näituste nimekirjad
  (MWC, TechAfrica), kohtu/seaduse tekstid, lekkeandmestikud.
  **Fact:** "to collect" osa on siiani kogumata üheks kaardiks.

### 1.3 Päriselt sügavalt kasutatud kohad (tõend puus)
Failide arv = grep-tabamused failides sorm/docs/cooperation/entities/
ai-mailbox, 2026-12-22. See mõõdab mainimist, mitte läbikäimise sügavust.
- **Wayback Machine** — 56 failis mainitud, CDX kasutatud saidi ajaloo
  kuupäevadeks (rapid-2 web-history). Sügavus: keskmine, üksikud
  domeenid, mitte süstemaatiline kõigi entiteetide domeenide kaart.
- **Citizen Lab 26, Insikt 28, WikiLeaks 24 failis** — uurimisraportid
  on põhiline sekundaarallikas, primary-read mitmel korral. Sügav.
- **OpenSanctions 18 failis, EGRUL 20 failis** — aga enamasti
  mainimine/ootel-märge; otsene EGRUL vormi lugemine on korduvalt
  "owed" (Kaisant, Argus-M, Bastion, 9 entiteeti korraga). Sügavus:
  poolik.
- **Yandex 15 failis** mainitud; **SearXNG 9 failis** — peamiselt K81
  negatiivne test ja slug-otsingu soovitus, mitte meie oma instantsi
  kaart. **OpenCorporates 7 failis** — K81 test: API 401, avalik
  veebileht fallbackina soovitatud, ehitamata.
- **DNS/CT üks sügav ring 2026-12-12:** rapid-1 (crt.sh, Cert Spotter,
  Mnemonic; Robtex/dns.ninja/viewdns/SecurityTrails Cloudflare taga
  blokeeritud) + rapid-8 (Google DoH, RIPEstat, HackerTarget reverse-IP).
  Sügav, aga ühekordne; crt.sh timeoutid (rbtxml.net, protei.info,
  protei-lab.*) jäid lahti. Shodan 1 mainimine (vana POST nimekiri,
  mitte SORM töö), Censys 0, SecurityTrails 1 (blokeeritud).
- **RU registriagregaatorid poolikult:** Checko 7, Rusprofile 4,
  SPARK-Interfax 2, List-Org 2, Zachestnyi Biznes 2, SBIS 1 failis.
  Üks live-lugemine tõendatud (Checko INN 7825483961 finantskaart
  strengthening-failis). Süsteemset võrdlust (sama INN mitmes
  agregaatoris + EGRUL primary) ei ole.
- **Patendid poolikult:** Rospatent 6, Google Patents 3, Espacenet 1
  failis; NTC Protei 2 patenti nummerdatud 2026-12-22, SORM/LI patenti
  ei leitud RU+EN. WIPO PatentScope kaardistamata.
- **Lekked/uurimisbaasid seed-tasemel:** ICIJ 7, OCCRP 9, Aleph 6,
  Offshore Leaks 1 failis mainitud; süstemaatilist entiteetide
  läbigrepimist ICIJ/Aleph baasidest ei ole tõendatud.
- **Hanked:** zakupki 4 failis; EIS/TED/Riigihanked logis üksikud
  mainimised. Operaatorite hanked on sites-and-bases "to collect"
  reas, kaardistamata.
- **Kohtud:** kad.arbitr 1 failis; RU kohtute (sudact, GAS Pravosudie)
  ja EE kohtute süstemaatilist kaarti ei ole.

### 1.4 K81 meetod — kõige sügavam kohtade test puus
- `cooperation/2026-12-13-k81-puudused-ja-parandused-method-lessons.md`
  (212 rida) + 4 K81 side-doci (514 rida kokku): OpenCorporates API 401,
  Äriregister API v1 500 Cloudflare, ssb.ee/e-krediidiinfo slug-reegel,
  teatmik.ee CAPTCHA, avaandmed.rik.ee soovitus vale, rist-allikate
  diff puudub, scrapterid ei võrdle. **Fact:** see on ainus koht, kus
  uurimiskohtade ligipääsu on päriselt testitud ja tulemus kirjas.
  Soovitused (OpenCorporates HTML-fallback, SearXNG slug-eelsamm,
  diff-skript) on siiani ehitamata.
- EE registrid K81 kaudu: äriregister, kataster, EMTA, kinnistusraamat
  (ID-samm), ssb/e-krediidiinfo/deal.ee agregaatorid. Ametlik vs
  agregaator eristus on reeglina kirjas, kaardina mitte.

### 1.5 Keeleallikad ja salvestus
- `sources-by-country-language/` 11 keelefaili, igaüks 18–24 rida,
  üks sweep keele kohta. See on allikate nimekiri, mitte
  otsimootorite/registrite kaart keele kaupa (milline mootor/foorum/
  register selles keeles töötab, pole kirjas).
- `storage-and-originals.md` (24 rida) + `storage-manifest-2026-12-12.md`
  (887 rida): binaaride teine koopia Dropboxis 755/875, 120 ootel
  429 järel. See on meie oma andmebaasi/salvestuse kaart, mitte
  välisallikate kaart. Graafi/vektorbaasi (relations.csv 144 rida)
  kõrval päris andmebaasi (nt SQLite/Postgres entiteetidest) ei ole —
  kõik on markdown+csv.

## 2. Mis on puudu — kunagi sügavalt kaardistamata

Iga punkt: koht → mida annaks SORM tööle → tasuta/tasuline (Likely,
kontrollida enne kasutamist) → järgmine samm. Omanik: Muse / teine AI /
ainult Margus (raha/ID).

### A. Otsimootorid ise
1. **Mootorite indeksite erinevus** (Google, Bing, Yandex, DuckDuckGo,
   Brave, Mojeek, Marginalia, SearXNG instantsid) — sama termin eri
   mootoris annab eri tulemuse, eriti RU/ET. Annaks: negatiivne
   tulemus muutub tõendiks ainult koos mootoriga. Tasuta. Samm: 20
   võtmeterminit × 6 mootorit tabel, tulemuste kattuvus; logisse
   mootori nimi kohustuslikuks. Omanik: teine AI.
2. **Yandex RU otsing sügavalt** (site:, INN, kirillitsa variandid,
   Yandexi enda registri- ja uudisteindeks) — RU firma jälg elab seal.
   Tasuta, captcha-piirangud Likely. Samm: Protei/Citadel/Nexign
   nimevormide Yandex-ring, võrdlus veebiotsinguga. Omanik: Muse.
3. **Oma SearXNG instants / metaotsing** — K81 soovitus ehitamata.
   Annaks slug-otsingu ja mootorite ühendamise ühe päringuga. Tasuta
   tarkvara, vaja hosti. Samm: otsus, kas host-silla masinasse või
   avalik instants; test K81 slug-juhtumiga. Omanik: Margus otsus,
   Muse ehitus.

### B. RU registrid ja agregaatorid
4. **EGRUL otsene vorm** (egrul.nalog.ru) iga INN kohta — asutajad,
   direktor, aadressimuutused primaryna. Annaks: "EGRUL form owed"
   otsad kinni (Kaisant, Argus-M, Bastion, 9 entiteeti). Tasuta,
   captcha Likely. Samm: üks INN test, tee ja piirangud kirja, siis
   pakina ülejäänud. Omanik: Muse.
5. **SPARK-Interfax / Kontur.Fokus / Rusprofile / Checko / SBIS /
   List-Org / Zachestnyi Biznes võrdluskaart** — kes näitab mida
   tasuta, kus paywall, kus vana info. Annaks: finantsid, seosed,
   kohtuasjad ühe INN kaardil. Osaliselt tasuline. Samm: sama INN
   (7825483961) kõigis, tabel. Omanik: teine AI, raha ainult Margus.
6. **RU kohtud** (kad.arbitr.ru arbitraaž, sudact, GAS Pravosudie) —
   vaidlused, pankrotid, riigihanke vaidlused. Tasuta. Samm: INN-id
   pakina läbi. Omanik: teine AI.
7. **RU hanked** (zakupki.gov.ru EIS, kommersant-hanked, operaatorite
   hankelehed) — kes ostis SORM/DPI/core, millal, mis hinnaga.
   Tasuta. Samm: Protei/Citadel/VAS/Norsi INN + märksõnad СОРМ.
   Omanik: Muse.

### C. Sanktsioonid proof-grade
8. **Konsolideeritud nimekirjade failid** (OFAC SDN/consolidated XML,
   EU FSF XML, UK FCDO, BIS Entity List, SECO, UA NSDC, JP/METI,
   Taiwan SHTC) — praegu otsing veebi kaudu, "unlisted" ei tohi
   kirjutada ilma faili grepita (02 kaardistuse top). Tasuta allalaad.
   Samm: failid alla, 41 entiteeti + inimesed grep, kuupäev kirja.
   Omanik: teine AI. See on kõige kiirem suur võit.

### D. Lekked ja uurimisbaasid
9. **ICIJ Offshore Leaks + OCCRP Aleph** süstemaatiliselt — omanikud,
   offshore-jälg (Andorra omanik!). Tasuta otsing, Aleph osaliselt
   registreerimisega Likely. Samm: entiteedid+inimesed pakina.
   Omanik: teine AI.
10. **WikiLeaks / Distributed Denial of Secrets / Citizen Lab
    andmestikud** — SORM tarnijate dokumendid (Spy Files jms).
    Tasuta. Samm: Protei/Citadel/Nexign/SpeechPro nimed läbi.
    Omanik: Muse.

### E. Patendid ja tehnika
11. **Rospatent + Google Patents + Espacenet + WIPO PatentScope**
    täiskaart — leiutajad = inimesed entiteetidesse, SORM/LI
    tehnika jälg. Tasuta. Samm: assignee otsing kõigile direct/
    similar firmadele. Omanik: teine AI.
12. **ETSI LI / 3GPP standardid, DPI kataloogid, näituste nimekirjad**
    (MWC, GITEX, TechAfrica, CIPR) — sites-and-bases "to collect"
    siiani tegemata. Tasuta/osaliselt. Samm: näituste osalejate
    nimekirjad aastate kaupa, Protei/Silat jälg. Omanik: teine AI.

### F. Domeenid, DNS, arhiiv
13. **CT/DNS teine ring** — crt.sh timeoutid kinni, Cert Spotter,
    passiivne DNS (Mnemonic, CIRCL), RIPEstat sügavamalt. Annaks:
    varjatud subdomeenid, teenuste ajalugu. Tasuta. Ainult passiivne,
    skaneerimist ei tee. Samm: rapid-1 lahtised domeenid uuesti.
    Omanik: Muse.
14. **Shodan/Censys/ZoomEye passiivne vaade** — ainult avalik
    indeks, mitte skaneerimine; kas Protei domeenide/IP-de kohta on
    midagi. Osaliselt tasuline. Samm: otsus Marguselt, kas üldse;
    tasuta piirides test. Omanik: Margus otsus.
15. **Wayback CDX süstemaatiliselt + archive.today + Common Crawl** —
    kõigi entiteetide domeenide ajalugu ühe tabelina, kustutatud
    lehed. Tasuta. Samm: domeenide nimekiri entiteetidest, CDX pakina.
    Omanik: teine AI.

### G. Keeled, foorumid, inimesed
16. **Foorumid/blogid keelte kaupa** (UURIMISE-OPETUS nõuab, logis
    forum 2 + blog 1 rida) — RU Habr/forums, ET foorumid, ar/fa/es
    kohalikud. Annaks: töötajate/inseneride jäljed. Tasuta. Samm:
    iga keelefaili juurde foorumite/blogide nimekiri + üks sweep.
    Omanik: teine AI.
17. **Telegram/VK kanalid ja grupid** RU telekom/SORM teemadel —
    kaardistamata. Tasuta avalik osa. Samm: kanalite nimekiri,
    ainult avalik lugemine. Omanik: Muse.
18. **Tööpakkumised** (hh.ru, SuperJob, LinkedIn) — hiring-signaalid
    on juba andnud leide (GOZ spetsialist), aga koha kaart puudub.
    Tasuta/osaliselt. Samm: firmade töökuulutuste ajalugu tabelina.
    Omanik: teine AI.
19. **Teiste riikide registrid** (Andorra, Küpros, KZ, AM, BY, AE,
    NL KvK, DE Handelsregister, UK Companies House, US state
    registrid) — omanikuahelad. Osaliselt tasuline/ID-ga. Samm:
    iga entiteedi riigi register tabelisse, ligipääsu tee kirja.
    Omanik: teine AI, ID/tasu ainult Margus.
20. **GLEIF LEI + OpenOwnership** — juriidilised isikud ja kasusaajad
    masinloetavalt. Tasuta. Samm: entiteedid läbi. Omanik: teine AI.

### H. Meie oma andmebaas
21. **Entiteetide masinbaas** — praegu markdown+relations.csv (144
    rida). SQLite/JSON eksport INDEX-ist annaks grepimise asemel
    päringud (kes on kelle omanik, kus sanktsioonikontroll võlgu).
    Tasuta, oma töö. Samm: generaator INDEX+frontmatter pealt,
    markdown jääb tõeks. Omanik: Muse.

## 3. Plaan teistele AIdele (järjekorras)

1. **Sanktsioonifailide grep pakina** (punkt 8) — üks töö, sulgeb
   8+ lahtist otsa, tasuta. Tulemus side-doc + logi read.
2. **EGRUL üks INN test, siis pakk** (4) — tee kirja sites-and-bases
   asemele uude atlasse, mitte ainult raportisse.
3. **Mootorite võrdlustabel** (1+2) — 20 terminit × mootorid,
   Yandex eraldi; logi mootoriväli korda.
4. **ICIJ/Aleph pakk** (9) + **patendid assignee pakk** (11).
5. **RU hanked + kohtud INN pakina** (6+7).
6. **Wayback CDX domeenide pakk** (15) + **CT teine ring** (13).
7. **Foorumid/blogid keelte kaupa** (16) iga keelefaili juurde.
8. **Uurimiskohtade atlas** — sites-and-bases.md kasvab tabeliks:
   koht | mida annab | tasuta/tasuline | ligipääsu tee | piirang |
   viimati testitud | entiteedid läbi käidud. Iga ülal töö täidab
   oma rea. See on see "lisa uurimine", mida Margus küsis — praegu
   seda atlasena ei ole, on seed + üksikud sügavad ringid.

Reegel kõigile: iga koht testitakse ühe päris entiteediga, tulemus
kirja koos kuupäeva ja piiranguga; "ei leitud" ainult koos meetodiga;
tasuline/ID samm ainult Marguse otsusega; passiivne ainult, skaneerimist
ei tee.
