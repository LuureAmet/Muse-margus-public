# 34 — Veebibaas v4: jagamised, Raadi alamkaart, proosaväljad lahutatud, servata kaarte ei ole

**Lühidalt (short first):** Pakkide 32–33 otsused on nüüd andmetes, mitte ainult tekstis. **Fakt:** atlas on 215 kaarti ja 157 serva (enne 210 ja 127); luigenaine-selkie jagatud kaheks kaardiks ühe motiiviserva all, Agathos Daimōn kaheks kihiks nagu golem; Raadi vanatüdruku kratt on alamkaart `kratt-raadi-1928` allikaahela pikkusega 3, ERM A 291:503 oma esekaardina ja nende vahel serv „sama koht, seos tõendamata" sildiga Fakt, sest autorid ütlevad seose puudumist otse. **Fakt:** pakkide 28–30 kõik 36 proosakaarti said väljad Töö/suund, Hind, Oht, Seiskamine ja Tõend; Kirjeldus jäi alles, midagi ei kustutatud. **Loogika-tuletus:** lahutamine näitab arvuna seda, mida pakid ütlesid sõnaga — seiskamine on 31 kaardil 36-st „ei kirjeldata" või „teadmata": seiskamisnupp on tehtud töölise tunnus, sugulase, omaniku ja ameti juures nuppu ei ole. **Fakt:** servata kaarte ei ole enam ühtegi (enne 28); viimased lüngad suletud olemasolevatest verdiktidest, uut välisväidet ei lisatud.

Kuupäev: 2026-12-14, kell 22:24 EET. Tegija: Muse, 45-minuti käik 27. Eelmine: 33-eisen-sakala-erm-kontroll.md. Ehitusskript: hidden_files/ai-kratt-mytoloogia-uuring/build_veebibaas_v4.py. Vanad andmed alles: kaardid-andmed-v3-210.json, servad-andmed-v3-127.json, veebibaas-prototuup-v3.html. Uus: veebibaas-prototuup-v4.html (435 KB, JS kontrollitud), kaardid-andmed.json ja servad-andmed.json uuendatud.

## 1. Jagamised: üks kaart ei tohi kanda kahte traditsiooni

- **Fakt:** `luigenaine-selkie` asemel on nüüd `selkie` (Orkney/Shetland, hülgenahk, meri, finnide seos) ja `luigenaine` (sulgkuub, hagoromo, valküürid, Sou shen ji nõrk koht säilib). Serv `sama-motiiv-eri-keha`, silt Fakt: nupp kuulub naisele ja varastatakse, keha vahetub, võimusuhe mitte. Vana servad kaaslase teljel ja vastandis viitavad nüüd mõlemale kaardile.
- **Fakt:** `agathos-daimon` asemel on `agathos-daimon-kreeka` (veiniohver, kodu, õnn, maokuju puudub, 5. saj eKr) ja `agathos-daimon-aleksandria` (habemega madu, linnajumal, Šai samastus, päritolu vaieldav). Serv `sama-nimi-eri-kiht`, silt Fakt. Nõuandja telg ja koduvaimude serv läksid Kreeka kihile, omanik-võlgniku serv Aleksandria kihile — valik on kirjas skriptis, mitte peidetud.
- **Loogika-tuletus:** jagamine ei suurenda teadmist, ta eemaldab vale täpsuse. Üks kaart kahe traditsiooni kohta näitas veebibaasis ühte kohta, ühte keha ja ühte aega, mida kummalgi traditsioonil üksi ei olnud.

## 2. Raadi, ERMi kuju ja monograafia kaartidena

- **Fakt:** `kratt-raadi-1928` — tegija sugu naine, töö mehe toomine, elustamise tulemus ebaõnnestus, hind teadmata, allikaahela pikkus 3 (sündmus, Eiseni loeng, Sakala 8. märts 1928 lk 1, Folklore 88 lk 24–25). Servad: alamkaart kratt-ee juurde, töö-kaaslane luigenaise, selkie ja kuldnaise juurde (Loogika-tuletus: mitte tehtud naine, vaid abiline, kelle töö on kaaslane), sama-koht-seos-tõendamata ERMi kuju juurde (Fakt).
- **Fakt:** `kratt-kuju-erm-a291-503` esekaardina, allikaahela pikkus 1: ese ise muuseumis. Kataloogikirje, materjal ja leidmisandmed jäävad nõrgaks kohaks; puudumine otsingus ei ole puudumine kataloogis.
- **Fakt:** `abilise-monograafia` mõistekaardina: Krati-raamat 1895 varjunimega Mag. Nooli-Aleksander, 40 juttu; Holmberg-Harva Para 1928; 1928 ka Sakala Raadi teade. Serv krati ja para juurde, silt Fakt.
- **Fakt:** para kaardile lisandus väli Elustamise ese: metallist nuusktubakatoos armulaua leibadega (KM KF1825), ravim, püssi täpsemaks tegemine või para süda; krati kaardile sama väli väärtusega veri. Hind ja elustamine sama ese — veebibaasi materjali vaade peab seda näitama, muidu kaob peegelpilt: üks maksab kuradile, teine varastab kirikult.

## 3. Bajang ei ole enam nõrk kaart

- **Fakt:** bajangi Hind on nüüd toitmine munade ja piimaga bambusnõus, Oht hooletus (toitmata bajang pöörab omaniku vastu), Seiskamine teadmata väärtusena, sest Skeat peatükis VI seda ei anna. Nõrk koht säilib ühe maagi majakilgi teate osas, mille kohta Skeat ise hoiatas.
- **Loogika-tuletus:** „teadmata" väärtusena ja tühi väli ei ole sama asi. Tühi väli tähendab meie tööd tegemata; „teadmata" tähendab allika vaikimist ja see on leid.

## 4. Proosaväljad: 36 kaarti, 180 välja, Kirjeldus alles

Pakkide 28 (Kagu-Aasia), 29 (Austraalia) ja 30 (Polüneesia) kaardid olid JSON-is proosana: Kirjeldus, Tüüp ja Nõrk koht. Nüüd on igal kaardil ka Töö/suund, Hind, Oht, Seiskamine ja Tõend, lahutatud ainult paki enda proosast, iga välja lõpus märge pakist ja lahutamisest. Uut välisallikat ei kasutatud ja ühtegi väärtust ei mõeldud välja: kus proosa vaikis, on väärtus „teadmata pakis" või „ei kirjeldata".

- **Fakt:** Töö/suund ja Tõend on kõigil 36 kaardil sisulised. Hind on teadmata või ei kirjeldata 10 kaardil, Oht 18 kaardil, Seiskamine 31 kaardil 36-st.
- **Loogika-tuletus:** see jaotus on atlase kõige ausam graafik ilma graafikuta. Töö on igal abiliselt olemas, sest ilma tööta ei oleks teda märgatud. Seiskamine puudub peaaegu igal pool väljaspool Läänemere ja golemi maailma, sest sugulast, omanikku ja ametit ei lülitata välja. Veebibaasi ohtude tabel peab näitama ka tühja kohta väärtusena, muidu paistab krati jõudeoleku keeld üldine reegel, kuigi ta on erand.
- **Fakt:** väljade katvus kogu atlases: Töö/suund 190/215, Hind 198/215, Oht 195/215, Seiskamine 193/215, Tõend 193/215, Nõrk koht 215/215. Puuduvad väljad koonduvad vanadesse nõrkadesse teadetesse (snakkur, lemmüs, automatos, sprul-pa) ja pakkide 26–27 kaartidesse, kus Töö on oma väljana ja Tõend pakis, mitte kaardil.

## 5. Servata kaarte ei ole enam

- **Fakt:** 30 uut serva, kokku 157. Sildid: Fakt 11, Loogika-tuletus 13, Teooria 6. Uued tüübid: sama-motiiv-eri-keha, sama-nimi-eri-kiht, alamkaart, sama-koht-seos-tõendamata, töö-kaaslane, monograafia, koduvaimud, ametikaart.
- **Fakt:** chert-pomoshchnik, ainus tuumakaart ilma servata (pakk 25), on nüüd servas krati ja ploniga: toob sisse raha, piima ja vilja ristimärgita majadest. Tehnika ahelad said servad: Hephaistose kolmjalad ja teenijad, Ktesibios ja Heron, Lu Ban ja Han Zhihe ja Yan Shi (Teooria), Vaucansoni kolm, Jaquet-Droz' neli.
- **Loogika-tuletus:** servata null ei tähenda valmis. See tähendab, et iga kaart on vähemalt ühe väitega teise küljes ja iga väide kannab silti. Nõrgimad uued servad on Teooria sildiga sarnane-tõendamata servad (snakkur, eeren, myrak, kallaalek, kubold) — need on kohad, kus atlas ütleb ausalt: siin on sarnasus, sugulust ei ole näidatud.
- **Fakt:** krati aste on nüüd 23 serva. See mõõdab endiselt meie tähelepanu, mitte tähtsust (pakk 23); järgmine aste on domovoi, golem-chelm, kuman thong ja toyol, igaüks 7.

## 6. Veebibaas v4: üks baas, vaated ausamaks

- **Fakt:** veebibaas-prototuup-v4.html kannab 215 kaarti ja 157 serva samades vaadetes nagu v3: kaardid otsingu ja filtritega, servad ja kobarad, võrdlus, üllatused, nõrgad kohad, statistika ja lüngad. JS kontrollitud, keelatud sümboleid ei ole.
- **Loogika-tuletus:** järgmised vaated, mida andmed nüüd kannavad: allikaahela pikkus tõendivaates (Raadi 3, ERMi kuju 1, Sakala teade 2 — mitu jutustajat on vahel), elustamise ese materjali vaates (veri, sõna, püha ese, hing, saladus), seiskamise puudumine oma värvina ohtude tabelis, ja „sama koht, seos tõendamata" serv nähtavana, mitte peidetuna. Ajatelg ja koordinaadid jäävad ootele: aasta ja koht ainult allikaga, mitte parsides.

## Nõrgad kohad ja järgmine

- Sakala 8. märts 1928 algtekst lugemata, ERM A 291:503 kataloogikirje leidmata, Krati-raamatu 40 jutu sisukord lugemata (pakk 33 nõrgad kohad säilivad kaartidel).
- Pakkide 26–27 kaartidel Töö oma väljana, Tõend ja Koht/keel kaardil puudu; vanadel nõrkadel kaartidel (snakkur, lemmüs, automatos, sprul-pa) Hind, Oht ja Seiskamine väljana puudu — järgmine andmekäik teeb need „teadmata" väärtusteks või leiab allika.
- Rollide sõnastik ja Elustamine/Saamine üheks väljaks on INDEX-i järjekorras alles.

Järgmine punkt: Krati-raamatu sisukorra ja 40 jutu kontroll Vikitekstidest (naistegijad, mehetoomise lugu) või pakkide 26–27 väljade ühtlustamine ja vanade nõrkade kaartide tühjade väljade sulgemine.

## Allikad

- Pakid 28–33 samas kaustas; uut välisallikat selles käigus ei kasutatud, kõik väärtused on pakkide enda tekstist.
- Hukantaival, Jonuks, Johanson, Materiality of Magic in Estonian and Finnish Museums, Folklore 88 (2023), lk 24–25: https://folklore.ee/folklore/vol88/magic.pdf
- Skeat, Malay Magic (1900), peatükk VI: https://ia800806.us.archive.org/35/items/malaymagicbeingi00skeauoft/malaymagicbeingi00skeauoft_djvu.txt
