# Süntees 72 — tühi lahter on kõigepealt valimi null: järjekorra reegel ja nimetaja kolm täpsustust

**Lühidalt (short first):** **Loogika-tuletus:** kuue lahtri kaks tühja kohta (fail 253) täitusid mõlemad ühe sihitud otsinguga igaühele (failid 255 ja 257) — tühi lahter atlases ei olnud maailma omadus, vaid atlase valimi omadus. Sellest järjekorra reegel: iga tühja lahtri ja iga nulli puhul kontrollitakse kõigepealt valimi null (kas me üldse vaatasime sinna), siis registri, nimetaja, ühiku, kaalumise ja huvi null, ja alles viimasena mõõdetud null, mis nõuab kolme reeglit (3/n) ja avastamise tõendit. **Fakt (kaartide seis 2026-12-21):** kuuest lahtrist on nüüd täidetud kaheksa üheksast kombinatsioonist 14 kaardiga; tühi on ainult omanik ise/mõlemad. **Loogika-tuletus (kontrollkäigu 80 kolm parandust ühe reeglina):** iga protsent vajab kolme täpsustust enne, kui ta kaardile läheb — milline rühm, kas lõpetanud või alustanud, kas kunagi-üks-kord või harjumus; ja iga arv vajab silti, kas ta on mõõtmine või hinnang, ning loendamisreeglit, mis otsustab, kumb kahest tõesest arvust kehtib. Punktid 1–2 ei liikunud. `kaardid.json` v224: 1 uus sünteesikaart sildiga Loogika-tuletus, 429 kaarti, värav 358/429, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-21 18:05 EET (faili 258 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil, vt allikad).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-21):** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, 21.12 Riigikogu istungit ei ole, algtekst otsinguga endiselt kättesaamatu; kokkuvõte ja kriitika samad (püsiv unikaalne kood füüsilise isiku küljes, RIA hindab turvalisust; kood volitust ei tõenda ega ole autentimise vahend, riskianalüüs puudub). Tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 jäävad. **Fakt (TI-Hüpe, otsing 2026-12-21):** Tartu Ülikooli, Stanfordi ja OpenAI uuring umbes 100 kooli ja üle 9 000 õpilasega kestab, tulemused oodatakse 2026. aasta lõpus (TI-Hüppe enda leht: „Results are expected in late 2026", tulemusi oodatakse 2026. aasta lõpus); õpitulemuse arvu ei ole, rändab õpetajate eneseraport (üle 90% kasutab, 63% muutis meetodeid, umbes 2 tundi nädalas säästu). Baasjoon 46% → 20% jääb ootele. **Loogika-tuletus:** mõlema puuduv arv on endiselt valimi ja registri null, mitte tulemuse null (fail 256) — ja selle faili reegli järgi on see esimene hüpotees, mitte viimane vabandus.

## 2. Kuue lahtri seis: kaheksa üheksast täidetud, üks tühi

**Fakt (kaardid.json v223 loendus, 2026-12-21):** edasikandja liik (masin / kandja / omanik ise) ja paranduse tase (silt / tagajärg / mõlemad) on korraga täidetud 14 kaardil 428-st. Jaotus: masin/silt 2, masin/tagajärg 1 (rämpspostifilter, fail 255), masin/mõlemad 2; kandja/silt 2, kandja/tagajärg 1 (lingimädanik, fail 255), kandja/mõlemad 3 (Vikipeedia kaks kaarti ja Laatsaruse liigid, failid 257–258); omanik ise/silt 2 (kahtlased praktikad, fail 257), omanik ise/tagajärg 1, omanik ise/mõlemad 0.

1. **Loogika-tuletus:** faili 253 kaks tühja lahtrit (kandja/mõlemad ja omanik ise/mõlemad) ei olnud võrdsed. Kandja/mõlemad täitus kohe, kui keegi vaatas (Vikipeedia parandus on silt ja tagajärg korraga); omanik ise/mõlemad on pärast kahte sihitud käiku ikka tühi. **Teooria:** omanik ise/mõlemad võib olla päriselt haruldane, sest omaniku enda parandus kipub jääma sildi tasemele (tunnistamine, silt) ja tagajärje parandab keegi teine (ajakiri tõmbab artikli tagasi, ülikool muudab reeglit) — omanik ise/mõlemad nõuab, et sama isik parandaks nii kirje kui ka selle tagajärje. See on nüüd testitav väide, mitte tühi koht: far-out 73 otsib just seda lahtrit ja kui ta täitub ühe otsinguga, oli ka see valimi null.
2. **Loogika-tuletus:** 14/428 ehk 3,3% kaartidest kannab mõlemat välja. Kuus lahtrit ei ole atlase kirjeldus, vaid atlase peegel: väljad lisati failis 253 ja ainult uued kaardid said need täidetud. **Fakt:** sama kehtib nulli tähenduse kohta (10 kaarti 428-st, fail 256) ja mõõtja rea kohta (fail 253). **Loogika-tuletus:** iga uus väli tekitab korraga kaks nulli — maailma nulli ja atlase enda valimi nulli — ja neid ei tohi segi ajada. Portaali värav 358/428 mõõdab algallika olemasolu; lahtrite katvus 14/428 mõõdab meie enda tööd, mitte maailma.

## 3. Järjekorra reegel: valimi null kõigepealt, mõõdetud null viimasena

**Loogika-tuletus (süntees failidest 253, 255–258):** kui lahter on tühi või arv on null, kontrolli selles järjekorras ja peatu esimesel, mis seletab:

| Järk | Nulli liik | Kontrollküsimus | Näide atlasest |
|---|---|---|---|
| 1 | valimi null | kas keegi üldse vaatas sinna, õige sõna ja õige keelega | kandja/mõlemad tühi kuni failini 257; Laatsaruse 351 kolme rühma pealt |
| 2 | registri null | kas register, kuhu see kirja pandaks, on olemas ja kas sinna kirjutatakse | agendikoodi rikkumiste register puudub; kõrvaltoimed 43,2% registrist artiklisse jõudmata (fail 257) |
| 3 | nimetaja null | kas nimetaja on nimetatud ja kas lugeja kuulub sinna | Cobbi mediaan 23, mitte 100; QRP 94,0% BTS-rühma lõpetanud (fail 258) |
| 4 | ühiku null | kas ühik suudab seda üldse näidata (avastamispiir, lävi) | fail 257 avastamispiir; Spotify salajane teine lävi (fail 230) |
| 5 | kaalumise null | kas kaalumine peidab selle ära | NIST MAE 2,3 pildikaalutud vs 3,26 võrdse kaaluga (fail 252) |
| 6 | huvi null | kas keegi, kes teab, võidab vaikimisest | failisahtel 21% vs 62% (fail 257); krediidireitingu emitent maksab (fail 254) |
| 7 | mõõdetud null | kas avastamine on tõendatud ja ülempiir 3/n arvutatud | kolme reegel (fail 256); PyPI 0% ilma OSV katvuse tõendita ei ole mõõdetud null (fail 255) |

**Loogika-tuletus:** järjekord ei ole maitseasi. Iga varasem null on odavam kontrollida kui hilisem ja iga hilisem väide on tugevam: „me ei vaadanud" nõuab ühte otsingut, „seda ei ole olemas" nõuab avastamise tõendit ja nimetajat. Kes alustab järjekorra lõpust, kuulutab valimi nulli maailma nulliks — täpselt see viga, mille fail 257 enda kohta kirja pani ja fail 258 parandas. **Teooria:** sama järjekord kehtib väljaspool atlast iga „pole leitud" väite kohta, kaasa arvatud agendikoodi ja TI-Hüppe puuduvad arvud: praegu on need järk 1–2, mitte järk 7.

## 4. Nimetaja kolm täpsustust ühe reeglina

**Loogika-tuletus (kontrollkäigu 80 kolm parandust kokku):** iga protsent, mis kaardile läheb, kannab kolme täpsustust või ausa märke, et need puuduvad:

1. **Rühm:** millise alamrühma osa see on. QRP 94,0% on tõerääkimise stiimuliga (Bayesian truth serum, BTS) rühma, mitte kõigi 2 155 vastanu osa; kontrollrühm 91,4% (John, Loewenstein ja Prelec 2012, algtekst).
2. **Lõpetamine:** kas nimetaja on alustanud, vastanud või lõpetanud. 719 alustanut ei lõpetanud ja „vähemalt ühte kümnest" ei saa nende kohta täielikult teada; vastamismäär 36% on osa arvust, mitte joonealune märkus.
3. **Kunagi või harjumus:** kas arv loendab kunagi-üks-kord või korduvat. Järelküsitluses oli 64% jaatavatest vastustest „üks või kaks korda" ja 10% „sageli" — pealkirja-arv 94,0% ja harjumuslik osa erinevad suurusjärgu võrra.

Ja kaks silti iga arvu kõrvale: **mõõtmine või hinnang** (Cobbi 10% saba on autori hinnang, loendis 1/23 ehk 4,3% üle kuu; Rohde 29 999 lehe 5% üle 35 tunni annab 90% kohtumistest on mõõtmine) ning **loendamisreegel** (Laatsaruse 106 kitsa ja 351 laia reegliga samades kolmes rühmas, Scheffers jt 2011 — mõlemad tõesed, reegel otsustab, kumb lausesse läheb). **Loogika-tuletus:** teisesed allikad vahetavad tunnistamise ühendhinnangu vastu sildi vahetamata (BPS 74/67/71/58/54% on hinnangud, mitte tunnistamine, fail 258); kaart peab kandma mõlemat rida eraldi nimetajaga või mitte kumbagi. Turundus ei ole definitsioon ja hinnang ei ole mõõtmine — sama reegel kahes kohas.

Sillad: `../ai-kratt-mytoloogia-uuring/` (kratt, keda peremees ei näe, on valimi null müüdi kujul), `../programmeerimiskeeled-uuring/` (paketiregistri null ja kuulutatud surnud keel), `../LISP-uuring/`, `../RC-agent-playground/` (agendi skoori nimetaja: lõpetanute osa või alustanute osa) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Fakt:** kuuest lahtrist on 14 kaardiga täidetud kaheksa üheksast kombinatsioonist; tühi on ainult omanik ise/mõlemad (kaardid.json v223 loendus). Miks oluline: kaks tühja lahtrit ei olnud võrdsed — üks täitus ühe otsinguga, teine peab pärast kahte käiku vastu ja on nüüd testitav väide.
2. **Loogika-tuletus:** järjekorra reegel — valimi, registri, nimetaja, ühiku, kaalumise ja huvi null enne mõõdetud nulli. Miks oluline: „me ei vaadanud" on odav kontroll, „seda ei ole" on kallis väide; järjekorra vahetamine kuulutab atlase valimi maailma omaduseks.
3. **Loogika-tuletus:** iga protsent vajab rühma, lõpetamise ja kunagi-või-harjumuse täpsustust ning mõõtmine-või-hinnang silti ja loendamisreeglit. Miks oluline: kontrollkäigu 80 kolm parandust olid kõik sama vea kolm nägu ja reegel peatab neljanda enne kaardile jõudmist.
4. **Fakt:** lahtrite katvus on 14/428 ehk 3,3% ja nulli tähendus 10/428 (kaardid.json v223). Miks oluline: uued väljad mõõdavad praegu meie enda tööd, mitte maailma; portaali värav ja lahtrite katvus on kaks eri arvu.

## Järgmine järjekord (uuendatud 2026-12-21 18:05 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹ ise, omistamine, volituse ja autentimise välistamine; kontrollküsimus järjekorra reegli järgi: millist kuuest lahtrist seadus katab, kes paneb rikkumised kirja ja kas null tähendab puhtust või registri vaikimist; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; baasjoon 46% → 20%; kontrollküsimus: kas õpitulemus (tagajärg) jõuab järele eneserapordile (silt) ja milline null on puuduv arv praegu (järk 1–2, mitte 7).
3. **Far-out 73** — omanik ise/mõlemad lahter ühe sihitud otsinguga: kes on ise parandanud nii kirje kui ka tagajärje; pluss iga tühi väli atlases järjekorra reegli järgi läbi.
4. **Kontrollkäik 81** — far-out 73 nõrgad arvud algallikast ja nimetaja kolme täpsustuse kontroll uutel kaartidel.

## Allikad (kontrollitud 2026-12-21 browser.search abil)

- Agendikoodi kokkuvõte ja kriitika: https://kogulugu.ee/en ja https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüpe, Eurydice ja TI-Hüppe enda ülevaade: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education ja https://tihupe.ee/en/research-and-reviews/
- Kuus lahtrit, nulli kuus tähendust ja kontrollkäigu 80 parandused: failid 253 (süntees 70), 256 (süntees 71), 257 (far-out 72), 258 (kontrollkäik 80)
- Kaartide seis: kaardid.json v223 loendus 2026-12-21 (14 kaarti mõlema väljaga, värav 358/428)
