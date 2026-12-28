# Süntees 71 — null ei ole üks arv: igal mõõtja liigil on oma null

**Lühidalt (short first):** **Loogika-tuletus (failide 253–255 pealt):** mõõtja rida vajab nulli välja, sest null tähendab iga liigi all eri asja ja vale null loetakse puhtuseks. Kuus nulli: **kaalumise null** (kategooria ei ole korvis, tema hind võib liikuda ilma arvu liigutamata), **nimetaja null** (0/n on mõõtmine, 0/0 ei ole arv), **registri null** (pole kirja pandud ei ole pole juhtunud — PyPI 0% OSV katvuse auguna, fail 252), **ühiku null** (läve või ümarduse alla jääv ei ole olematu), **valimi null** (pole vaadatud ei ole pole olemas) ja **huvi null** (huvitatud mõõtja vaikimine ei ole tulemus). **Fakt (Hanley ja Lippman-Hand 1983, rule of three — kolme reegel):** isegi aus mõõdetud null ei tähenda nullriski: 0 sündmust n vaatlusest annab ülempiiri umbes 3/n (0/100 juures umbes 3%, 0/1000 juures 0,3%) ja reegel eeldab usaldusväärset avastamist — registri nulli peal ta ei tööta. **Fakt (kaardid.json v220 loendus):** kuue lahtri seis pärast kontrollkäiku 79 — paranduse tase 10 kaardil 422-st, puhas tagajärg nüüd masinal ja kandjal olemas (rämpspostifilter, lingimädanik), tühjad on kandja/mõlemad ja omanik ise/mõlemad. Punktid 1–2 ei liikunud. `kaardid.json` v221: 2 uut kaarti (kolme reegel algallikaga, süntees 71), uus väli `nulli_tahendus` näitekaartidel, 424 kaarti, värav 354/424, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-21 15:53 EET (faili 255 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil, vt allikad).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-21):** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, 21.12 istungit ei ole, algteksti paragrahv 43¹ otsinguga endiselt kättesaamatu; leitav on kokkuvõte ja kriitika (kood volitust ei tõenda, ei ole autentimise vahend, turvalisust hindab hiljem RIA). Tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 jäävad. **Fakt (Eurydice, otsing 2026-12-21):** Tartu Ülikooli, Stanfordi ja OpenAI uuring umbes 100 kooli ja üle 9 000 õpilasega kestab, esimesed tulemused oodatakse 2026. aasta lõpus; õpitulemuse arvu ei ole, rändab õpetajate eneseraport (üle 90% kasutab, 63% muutis meetodeid, umbes 2 tundi nädalas säästu). Baasjoon 46% → 20% jääb ootele. **Loogika-tuletus:** mõlema ootamine on praegu valimi null, mitte tulemuse null — mõõtmine ei ole veel vaadanud. Kui arv saabub, tuleb nulli liik kaardile kirjutada enne arvu tõlgendamist: agendikoodil registri null (kes paneb rikkumise kirja), TI-Hüppel huvi ja valimi null (rakenduse tegija OpenAI on uuringu osaline, fail 255).

## 2. Kuue lahtri seis pärast kahte uut kaarti

**Fakt (v220 loendus, 422 kaarti):** `paranduse_tase` 10 kaardil (silt 5, tagajärg 3, mõlemad 2), `mootja_rida` 10 kaardil, `edasikandja_liik` 25 kaardil. Risttabel:

| Allikas | Silt | Tagajärg | Mõlemad |
|---|---|---|---|
| Masin | 2 (taustakontroll, NIST vanusehinnang) | 1 (rämpspostifilter) | 2 (Roseville, krediidiaruanne) |
| Kandja | 2 (EXIF, C2PA) | 1 (lingimädanik) | 0 |
| Omanik ise | 1 (HARKing) | 1 (npm/PyPI nime lõks) | 0 |

**Loogika-tuletus:** kaks tühja lahtrit on mõlemad „mõlemad" veerus — atlas leiab kergemini näite, kus silt ja tagajärg on eri aadressidel, kui näite, kus üks parandus teeb mõlemad korda. Vikipeedia (kandja/mõlemad, mediaan 4 minutit ja saba aastateni, fail 255) ja kahtlased uurimispraktikad (omanik ise/silt) on tekstis olemas, kaardina mitte; need on far-out 72 töö. **Teooria:** „mõlemad" lahtrite tühjus ei ole juhus — parandus, mis teeb sildi ja tagajärje korraga korda, on kallim ja harvem kui parandus ühel aadressil, nii maailmas kui atlases. Seda ei tõesta kaks tühja lahtrit, aga järgmised kaardid kas täidavad need kergesti (teooria nõrgeneb) või jäävad lahtrid tühjaks ka otsimise järel (teooria tugevneb).

## 3. Nulli kuus tähendust mõõtja rea all

**Fakt (Hanley ja Lippman-Hand, JAMA 1983):** null lugeja ei tähenda „riski ei ole" ja null lugeja ei keela riski suuruse kohta järeldust teha; 0/n määra ülemine 95% piir on umbes 3/n. **Fakt (reegli eeldused):** fikseeritud valim, sõltumatud vaatlused ja usaldusväärne avastamine. **Loogika-tuletus:** kolmas eeldus on atlase jaoks tähtsaim — kolme reegel töötab ainult mõõdetud nulli peal. Kui avastamine on auklik, ei ole 0/n ülempiir 3/n, vaid teadmata. Sellest kuus nulli, igaüks mõõtja liigi all:

1. **Kaalumise null** — kategooria kaal on null või teda korvis ei ole. Eesti CPI toidukaal 223,2 promilli ja USA eluase 35,6% (fail 254) näitavad vastupidist: mis korvis on suure kaaluga, liigutab arvu; mis korvist puudub, võib kallineda lõputult ilma pealkirja liigutamata. Null siin tähendab: mõõtja otsustas, et see ei loe.
2. **Nimetaja null** — 0/n on mõõtmine (keegi vaatas n korda ja ei leidnud), 0/0 ei ole arv (keegi ei vaadanud või nimetaja tekkis alles veast, fail 109). Rämpspostifiltri 0,0004% ja 20% (fail 255) on sama nulli kaks nimetajat: kaotatud kiri loetakse kas kõigi kirjade või ainult kohale pidanud kirjade peale.
3. **Registri null** — pole kirja pandud ei ole pole juhtunud. PyPI 0% pahatahtlikke nime lõkse võib olla OSV katvuse auk (fail 252); FBI NIBRS-i katvus 65% esimeses hinnangus ja 74,7% hilisemas (fail 254) näitab, et registri null kahaneb, kui register täieneb, ilma et maailm muutuks.
4. **Ühiku null** — läve, ümarduse või ühiku alla jääv ei ole olematu. Roseville'i firma 96% on märgid, mitte tervikud (fail 249); vaesuse ühik perekond peidab perekonna sees oleva jaotuse (fail 254). Null ühiku all tähendab: asi on väiksem kui mõõtja samm.
5. **Valimi null** — pole vaadatud ei ole pole olemas. Common Crawl inglise 42,6% ja hindi 0,21% (fail 254) on roomamise valik, mitte keelte suurus; C2PA 0,51% nimetaja on roomatud väljaandjad (fail 252). TI-Hüppe õpitulemuse puudumine on praegu valimi null.
6. **Huvi null** — huvitatud mõõtja vaikimine ei ole tulemus. Krediidireitingu emitent-maksab mudel ja konflikt regulaatori enda sõnades (fail 255); Arena privaatne testimine (fail 254) tähendab, et avaldatud null kaotuste kohta võib olla valitud null. Null huvi all tähendab: keegi võidab sellest, et arvu ei ole.

**Loogika-tuletus:** kaart vajab välja `nulli_tahendus` ainult siis, kui kaardi arv on null, puudub või vaikimine — iga kaardi peal oleks väli müra. Sõnavara: mõõdetud null / kaalumise null / nimetaja null / registri null / ühiku null / valimi null / huvi null / süntees. Selles käigus said välja näitekaardid: npm/PyPI (registri null), rämpspostifilter (nimetaja null), C2PA (valimi null), krediidiaruanne ja krediidireitingukaart, kui olemas (huvi null), kolme reegeli kaart (mõõdetud null) ja sünteesikaart (süntees).

## 4. Mida see järgmisele käigule tähendab

**Loogika-tuletus:** nulli küsimus tuleb esitada enne arvu saabumist, mitte pärast — agendikoodi ja TI-Hüppe kaardid peavad nulli liigi saama siis, kui arv veel puudub, muidu kirjutatakse tagantjärele see null, mis tulemusega sobib. **Fakt:** värav (algallikaga kaardid) on 354/424 ehk 83%; paranduse tase 10/424 ja mõõtja rida 10/424 on väravast kaugel, aga iga uus kaart sünnib nüüd kolme väljaga. **Teooria:** atlase järgmine küpsus ei ole uued teljed, vaid iga arvu juures kolm vastust: kus parandus asub (kuus lahtrit), kes arvu tegi (mõõtja rida) ja mida null tähendaks (nulli tähendus). Far-out 72 täidab kaks tühja lahtrit ja otsib nulli mujalt; kontrollkäik 80 kontrollib selle käigu nõrgad kohad algallikast.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati töö, mida peremees ei näe, on registri null), `../programmeerimiskeeled-uuring/` (paketiregistrid ja OSV katvus), `../LISP-uuring/`, `../RC-agent-playground/` (agendi vaikimine ja skoori null) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Fakt:** kolme reegel — 0 sündmust n vaatlusest annab ülempiiri umbes 3/n, mitte nullriski (Hanley ja Lippman-Hand 1983). Miks oluline: isegi aus null on vahemik, ja reegel töötab ainult usaldusväärse avastamise korral.
2. **Loogika-tuletus:** nullil on kuus tähendust mõõtja liigi järgi — kaalumine, nimetaja, register, ühik, valim, huvi. Miks oluline: vale null loetakse puhtuseks; PyPI 0% ja TI-Hüppe puuduv arv ei ole sama null.
3. **Fakt:** kuue lahtri tühjad kohad on nüüd kandja/mõlemad ja omanik ise/mõlemad (10 tasemega kaarti 422-st). Miks oluline: atlas leiab sildi ja tagajärje lahusoleku kergemini kui ühe paranduse, mis mõlemad korda teeb.
4. **Loogika-tuletus:** nulli liik tuleb kaardile kirjutada enne arvu saabumist. Miks oluline: tagantjärele valitakse null, mis tulemusega sobib — agendikood ja TI-Hüpe on selle testi kaks elavat juhtu.

## Järgmine järjekord (uuendatud 2026-12-21 15:53 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹ ise, omistamine, volituse ja autentimise välistamine; kontrollküsimus: millist kuuest lahtrist seadus katab, kes paneb rikkumised kirja ja kas null tähendab puhtust või registri vaikimist; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; baasjoon 46% → 20%; kontrollküsimus: kas õpitulemus (tagajärg) jõuab järele eneserapordile (silt) ja milline null on puuduv arv praegu.
3. **Far-out 72** — Vikipeedia (kandja/mõlemad) ja kahtlased praktikad (omanik ise/silt) kaartideks algallikast, pluss uued nurgad nulli kuue tähendusega.
4. **Kontrollkäik 80** — kolme reegeli algallikas ja eeldused, far-out 72 nõrgad arvud algallikast.

## Allikad (kontrollitud 2026-12-21 browser.search abil)

- Agendikoodi kokkuvõte ja kriitika: https://kogulugu.ee/en ja https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüpe, Eurydice ülevaade: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Kolme reegel, Hanley ja Lippman-Hand 1983 kokkuvõte: https://tryvantage.co/insights/paper-trail-hanley-lippman-hand-1983
- Kolme reegli eeldused ja ülempiir 3/n: https://polkas.github.io/posts/rule-of-three/
- Kuus lahtrit, mõõtja rida ja nulli näited: failid 253 (süntees 70), 254 (far-out 71), 255 (kontrollkäik 79)
- Kaardiloendused: kaardid.json v220 (422 kaarti), loendatud 2026-12-21 selles käigus
