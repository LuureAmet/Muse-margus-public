# Süntees 70 — kuus lahtrit atlases on peaaegu tühjad ja mõõtja on laiali kaheteistkümnel väljal

**Lühidalt (short first):** **Fakt (kaardid.json v217 loendus, 2026-12-21):** kuue lahtri koordinaat on kaartidel olemas ainult 8 kaardil 417-st (1,9%) — väli `paranduse_tase` on 8 kaardil, väli `edasikandja_liik` 22 kaardil ja mõlemad koos samal 8 kaardil. **Fakt:** lahtrite täitumine on ühepoolne — masin/silt 2, masin/mõlemad 2, kandja/silt 2, omanik ise/silt 1, omanik ise/tagajärg 1; puhtalt tagajärje lahter on masinal ja kandjal tühi, mõlemad-tase on ainult masinal. **Loogika-tuletus:** tekstid (failid 250–252) katavad kuus lahtrit paremini kui kaardid — rämpspostifilter, lingimädanik, Vikipeedia ja kahtlased uurimispraktikad on failis 251 olemas, aga kaardina taseme väljaga mitte. Atlas mõõdab nimesid paremini kui kahju ka omaenda andmebaasis: kiht `tagajärg` on 326 kaardil 417-st (78%), aga paranduse tase on märgitud 8-l. **Fakt:** mõõtja ei puudu atlasest — ta on laiali: 12 mõõtjaga seotud välja (`mootja` 28, `mootja_huvi` 69, `nimetaja_liik` 81, `nimetaja_tekib` 62, `nimetaja_omanik` 45, `marsruudi_valija` 65, `valismoetja` 59 ja teised) puudutavad kokku 203 kaarti 417-st (49%), aga ühtset rida, mille järgi küsida „kes kaalub, kes loendab, kes paneb kirja", ei ole. **Loogika-tuletus:** mõõtja rida on seitsmes koht mitte uue teljena, vaid indeksina olemasolevate väljade kohal: kaalumine, nimetaja, register ja katvus, ühik, valim ja roomamine, huvi. Punktid 1–2 ei liikunud. `kaardid.json` v218: 1 uus sünteesikaart, uus väli `mootja_rida` viiel näitekaardil, 418 kaarti, värav 349/418, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-21 13:41 EET (faili 252 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil, vt allikad).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-21):** agendikoodi eelnõu 1092 SE algtekst on otsinguga endiselt kättesaamatu; leitav on kriitika (Tõnu Tammer, 7.12.2026), mille järgi kood volitust ei tõenda, ei ole autentimise vahend ja riigi infosüsteemis tohib tarkvara kaudu toiminguid teha ainult agendikoodiga. Tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 jäävad faili 240 seisuga. **Fakt (Eurydice, otsing 2026-12-21):** Tartu Ülikooli, Stanfordi ja OpenAI uuring umbes 100 kooli ja üle 9 000 õpilasega kestab, esimesed tulemused oodatakse 2026. aasta lõpus; õpitulemuse arvu avaldatud ei ole, rändab õpetajate eneseraport (üle 90% kasutab, 63% muutis meetodeid, umbes 2 tundi nädalas säästu). Baasjoon 46% → 20% jääb ootele. **Loogika-tuletus:** mõõtja rea küsimus mõlemale on nüüd täpsem — agendikoodi juures on mõõtja register, kes paneb rikkumised kirja ja kelle katvus otsustab, kas null tähendab puhtust või vaikimist (fail 252, OSV näide); TI-Hüppe juures on mõõtja ülikoolide ja OpenAI ühisuuring, mille nimetaja (9 000 õpilast) on teada, aga tagajärje arv mitte. Kummalgi ei ole mõõtja puuduv, mõõtmine on pooleli.

## 2. Kuus lahtrit kaartidel: 8 kaarti 417-st

**Fakt (v217 loendus):** `edasikandja_liik` 22 kaardil (kandja 9, masin 6, omanik ise 5, süntees 2), `paranduse_tase` 8 kaardil (silt 5, mõlemad 2, tagajärg 1). Mõlemad väljad koos on samal 8 kaardil; 14 kaardil on allikas märgitud, aga tase mitte. **Fakt (risttabel):**

| Allikas | Silt | Tagajärg | Mõlemad |
|---|---|---|---|
| Masin | 2 (taustakontroll, NIST vanusehinnang) | 0 | 2 (Roseville, krediidiaruanne) |
| Kandja | 2 (EXIF, C2PA) | 0 | 0 |
| Omanik ise | 1 (HARKing) | 1 (npm/PyPI nime lõks) | 0 |

**Loogika-tuletus:** tühjad lahtrid ei tähenda, et atlasel näiteid ei oleks. Fail 251 andis masin/tagajärg lahtrile rämpspostifiltri (98% rämpsu kõrvaldatud, 0,1% õiguspärast kaotatud, Cormack ja Lynam 2006), kandja/tagajärg lahtrile lingimädaniku (51,7% DOI-dest väljast kättesaamatu, Klein ja Balakireva 2021), kandja/mõlemad lahtrile Vikipeedia (vandalismi mediaanparandus neli minutit, saba aastaid, Cobb 2009) ja omanik ise/silt lahtrile kahtlased uurimispraktikad (pool tunnistas valikulist aruandlust, John jt 2012). Need on tekstis, mitte kaardina taseme väljaga. **Loogika-tuletus:** see on sama haigus, mida atlas teistel mõõdab — silt (fail, pealkiri, kiht `tagajärg` 326 kaardil) rändab, tagajärg (kas keegi saab kaardi järgi lahtri leida) jääb maha. Kaardibaas on kandja ja tema vaikeseade on sildi mahajätmine, nagu C2PA puhul (0,51%, fail 252).

**Teooria (failist 251, nüüd arvuga):** kui taseme väli kunagi kõigil kaartidel täita, selgub, et enamik atlase arve on sildi arve. Esimene mõõtmine toetab seda: 8 tasemega kaardist 5 on puhas silt, 2 mõlemad, 1 puhas tagajärg. Valik on kallutatud (näitekaardid valiti teadlikult), nii et osakaal ei ole maailma ega atlase osakaal — aga suund on sama, mis faili 251 teoorias.

## 3. Mõõtja rida: seitsmes koht on indeks, mitte telg

**Fakt (v217 loendus):** mõõtjaga seotud välju on vähemalt 12: `nimetaja_liik` 81, `mootja_huvi` 69, `marsruudi_valija` 65, `valija_perekond` 65, `nimetaja_tekib` 62, `valismoetja` 59, `nimetaja_omanik` 45, `mootja` 28, `teine_andmeallikas` 27, `teise_allika_liik` 26, `enesehinnangu_liik` 24, `nimetaja_serv` 8. Vähemalt üks neist on 203 kaardil 417-st (49%). **Loogika-tuletus:** mõõtja on atlasesse sisse ehitatud iga nurga alt eraldi — huvi, nimetaja, valija, välismõõtja —, aga keegi ei saa ühe päringuga küsida kõiki kaarte, kus arvu muutis mõõtja, mitte asi. Faili 252 neli arvu näitavad, miks see rida peab olema üks: NIST-i MAE 2,3 vs 3,26 on **kaalumine** (kes loeb, milline vanus loeb rohkem), FTC 20% vs 21% on **nimetaja** (kelle kohta protsent käib), npm 32,7% vs PyPI 0% on **register ja katvus** (kes paneb kirja ja kui palju ta näeb), Roseville'i 96% on **ühik** (märk vs tervik, fail 249). Neljas on C2PA **valim ja roomamine**: Metawatch roomab üle 500 väljaandja 122 riigis, igalt kuni 20 juhtfotot — 0,51% nimetaja on roomamise valik, mitte maailma pildid. Viies on **huvi** (`mootja_huvi`, 69 kaarti): kes võidab arvu pealt, mida ta ise mõõdab.

**Loogika-tuletus:** kuus lahtrit vastavad küsimusele „kus parandus asub", mõõtja rida vastab küsimusele „miks arv on selline, nagu ta on". Need on eri küsimused ja seepärast ei ole mõõtja neljas allikas ega seitsmes lahter samas tabelis — ta on rida tabeli all, mis käib iga lahtri kohta. Selles käigus sai väli `mootja_rida` viis näitekaarti: NIST (kaalumine), krediidiaruanne (nimetaja), npm/PyPI (register ja katvus), Roseville (ühik), C2PA (valim ja roomamine). Sõnavara: kaalumine / nimetaja / register ja katvus / ühik / valim ja roomamine / huvi / süntees.

## 4. Mida see järgmisele käigule tähendab

**Loogika-tuletus:** taseme välja tagantjärele täitmine kõigil 417 kaardil ilma algallikata oleks omaniku-ise silt atlase enda kohta (fail 250). Õige järjekord on vastupidine: iga uus kaart saab allika, taseme ja mõõtja rea kohe sünnil, vanad kaardid saavad väljad ainult kontrollkäigus, kus algallikas loetakse uuesti. **Fakt:** värav (algallikaga kaardid) on 349/417 ehk 84%; taseme katvus 8/417 ehk 2% ja mõõtja rea katvus pärast seda käiku 6/418 ehk 1,4% on väravast kaks suurusjärku taga. **Teooria:** atlase järgmine küpsusaste ei ole uute telgede lisamine — telgi on juba üle 70 sõnavara —, vaid olemasolevate telgede ühendamine üheks küsitavaks reaks iga koordinaadi kohta: allikas korda tase, all mõõtja rida. Far-out 71 peaks otsima mõõtjat mujalt samade viie liigi järgi ja kontrollkäik 79 peaks täitma tühjad lahtrid (masin/tagajärg, kandja/tagajärg, kandja/mõlemad) faili 251 näidete kaartidega algallikast.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati nimi ja töö eri aadressidel, mõõtja on peremees), `../programmeerimiskeeled-uuring/` (paketinimed, register ja OSV kui mõõtja register), `../LISP-uuring/`, `../RC-agent-playground/` (agendi identiteet, volitus ja kirja panemine) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Fakt:** kuue lahtri koordinaat on kaartidel 8 kaardil 417-st (1,9%); puhas tagajärg on masinal ja kandjal tühi lahter. Miks oluline: tekstid katavad lahtrid, kaardibaas mitte — atlasel on sama sildi mahajäämine, mida ta C2PA juures mõõdab.
2. **Fakt:** mõõtjaga seotud 12 välja puudutavad 203 kaarti 417-st (49%), aga ühtset mõõtja rida ei ole. Miks oluline: mõõtja ei puudu, ta on laiali — seitsmes koht on indeks olemasoleva kohal, mitte uus telg.
3. **Loogika-tuletus:** mõõtja viis liiki — kaalumine, nimetaja, register ja katvus, ühik, valim ja roomamine — pluss huvi seletavad faili 252 kõik neli arvu muutust. Miks oluline: arv muutub mõõtja, mitte asja pärast, ja liik ütleb, millist parandust küsida.
4. **Fakt:** kiht `tagajärg` on 326 kaardil (78%), paranduse tase 8-l (2%). Miks oluline: atlase silt enda kohta on tagajärg, mõõdetud tase on enamasti silt — vahe on atlase enda vaikimise koht, nüüd arvuga.

## Järgmine järjekord (uuendatud 2026-12-21 13:41 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — algtekst otsinguga kättesaamatu; paragrahv 43¹ ise, omistamine, volituse ja autentimise välistamine, kontrollküsimus: millist kuuest lahtrist seadus katab, kes annab nime välja ja kes paneb rikkumised kirja (mõõtja: register ja katvus); tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; baasjoon 46% → 20%; kontrollküsimus: kas õpitulemus (tagajärg) jõuab järele eneserapordile (silt) ja kes on mõõtja.
3. **Far-out 71** — mõõtja mujal viie liigi järgi: kes kaalub, kes valib nimetaja, kes paneb kirja, mis on ühik, keda roomatakse; mis juhtub nulliga.
4. **Kontrollkäik 79** — tühjad lahtrid kaartideks algallikast: rämpspostifilter (masin/tagajärg), lingimädanik (kandja/tagajärg), Vikipeedia (kandja/mõlemad), kahtlased uurimispraktikad (omanik ise/silt).

## Allikad (kontrollitud 2026-12-21 browser.search abil)

- Agendikoodi kriitika (teine allikas): https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüpe, Eurydice ülevaade: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Kuus lahtrit ja taseme väli: failid 250 (süntees 69), 251 (far-out 70), 252 (kontrollkäik 78)
- Kaardiloendused: kaardid.json v217 (417 kaarti), loendatud 2026-12-21 selles käigus
