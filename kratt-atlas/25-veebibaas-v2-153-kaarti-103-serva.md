# Veebibaas v2 — kõik 153 kaarti ja 103 serva ühes prototüübis

**Lühidalt (short first):** Prototüüp on nüüd täisbaas, mitte 20 näidiskaarti. **Fakt:** [veebibaas-prototuup-v2.html](veebibaas-prototuup-v2.html) sisaldab kõik **153 kaarti** puhastusfailidest 19–22 ja 24 (väljad sõna-sõnalt, id-d samad mis servade loendis) ja kõik **103 serva** failist servad-andmed.json. Vana [veebibaas-prototuup.html](veebibaas-prototuup.html) (v1, 20 näidiskaarti) jääb alles nähtava vana kopiana, seda ei kustutatud ega kirjutatud üle. Uus masinloetav fail [kaardid-andmed.json](kaardid-andmed.json) on kaartide andmed eraldi, et järgmine ehitaja ei peaks md-teksti uuesti parsima. **Loogika-tuletus:** täisbaas näitab kohe, et atlas ei ole enam krati perekonna lugu ühe servaga: piirikaarte on rohkem kui tuumakaarte (78 piir, 60 tuum, 4 tuumale lähedal), seega veebibaasi vaikimisi vaade ei tohi olla „krati sugulased", vaid tuum/piir filter esimesena.

Kuupäev: 2026-12-14 15:35 EET. Tegija: Muse, Marguse tellimus 2026-12-14 02:08 EET, 45-minuti tsükkel, käik 18. Allikad: puhastusfailid 19–22 ja 24, servade loend 23 ja servad-andmed.json samas kaustas; uusi välisallikaid see käik ei lisanud — see on ehitus- ja andmekäik. Ehitusskript: hidden_files/ai-kratt-mytoloogia-uuring/build_veebibaas_v2.py (parsib md-kaardid, valideerib id-d servade vastu, kirjutab jsoni ja HTML-i). JS kontrollitud node --check abil, keelatud sümboleid ei ole.

## Vaated v2-s (üks baas, mitu vaadet)

1. **Kaardid** — otsing üle kõigi väljade, filtrid: osa (16 osa), tuum/piir klass, tüüp (tehtud/kutsutud/asustatud jah või ei). Lühivorm näitab kohta, tööd, hinda, ohtu, seiskamist ja üllatust; täiskaardil kõik väljad ja kaardi servad.
2. **Servad ja kobarad** — 103 serva, filter tüübi (41 tüüpi) ja sildi järgi. Hüperserv on kobarana nähtav, liikmed loetletud koos, paarikaupa sugulust ei tuletata (23 reegel). Suunatud serv noolega (laen, võimaldab), sugulus suunata.
3. **Võrdlus** — kaks täiskaarti kõrvuti; vaikimisi kratt-ee ja toyol-tuyul (08 verdikti kontrollimiseks).
4. **Üllatused** — iga kaardi üllatus ühes tabelis, samad filtrid.
5. **Nõrgad kohad** — iga kaardi nõrk koht ühes tabelis; väli on kohustuslik ja olemas 153/153 kaardil.
6. **Statistika ja lüngad** — tuum/piir, tüüp kolme väljana, osad, väljade katvus, servad sildi ja telje järgi, servata kaartide loend. Arvud parsitud samadest andmetest, mida vaated näitavad.

Teadlikult puudu, mitte unustatud: **ajatelg** ja **koordinaatidega kaart**. Kaartidel ei ole ühtset aasta välja (aeg on Koht/keel välja sees legendi/teksti/eseme ajana) ja koordinaate ei ole allikaga lisatud. Parsitud aasta oleks vale täpsus — ajatelg vajab enne aasta välja puhastust kandjaga (17 reegel: arv ainult kandjaga). Tahte telg (12) ja teadmise telg (13) on kaartide tekstis olemas, aga mitte eraldi filtrina, sest need väljad ei ole kaartidel ühtse nimega — järgmine puhastus, mitte väljamõeldud silt.

## Mida täisandmed näitasid (uued arvud, sildiga)

- **Fakt:** tuum/piir jaotus kogu atlases: piir 78, tuum 60, tuumale lähedal 4 (ongon ja kolm ravimikimpu), ehitatud ilma tuum/piir märketa 4, mõistekaart 2, tehnikakaart 2, märkimata 3 (banu-musa-seadmed, al-jazari-seadmed, jaquet-droz-muusik). Hoiatus- ja mõistekaardid vimana-hoiatus, sprul-pa-tiibet ja aitu-atua-perekond on piiri all, sest nende oma Tüüp-väli ütleb „Piir" — klass on kaardi enda sõna, mitte parseri otsus.
- **Fakt:** tüüp kolme väljana: tehtud jah 91 / ei 47 / osaline 9; kutsutud jah 37 / ei 99 / osaline 11; asustatud jah 39 / ei 93 / osaline 15. Teadmata 5 kaardil igas väljas (mõiste- ja keelekaardid), otsimata 1 (lemmus-vadja). **Loogika-tuletus:** atlas on tehtud asjade atlas, mitte kutsutud vaimude oma — kutsumine on vähemus ja peaaegu alati spetsialisti käes (08, 13).
- **Fakt:** väljade katvus: Koht/keel, Tüüp, Üllatus ja Nõrk koht 153/153; Tõend 152/153 (puudub automatos-aristoteles, mõistekaart); Keha 150; Töö/suund 149; Seiskamine 145; Hind 144; Oht 142; Elustamine 106 + Saamine 40 (kaks nime samale asjale — järgmine puhastus ühendab üheks väljaks, väärtusi muutmata); Elav traditsioon 75/153.
- **Fakt:** puuduv Hind/Oht/Seiskamine koondub kolme rühma: nõrgad teated (snakkur-is, lemmus-vadja), mõistekaart (automatos-aristoteles, sprul-pa-tiibet) ja ehitatud asi ilma loota (hephaistos-kolmjalad, alkinoos-koerad, archytas-tuvi, heron-aiolipile, antikythera). **Loogika-tuletus:** puudumine ei ole juhuslik — hind, oht ja seiskamine on lepingu väljad ja ehitatud asjal lepingut ei ole (20 verdikt kinnitub arvudes).
- **Fakt:** servadest 51 on hüperservad ja ainult 13 suunatud. Sildid: Fakt 54, Loogika-tuletus 29, Teooria 13, Tõenäoline 7. Teljed: töö 54, keha 29, nimi 26, hind 23. Suurim tüüp jääb „sarnane, sugulus tõendamata" (17), teine „vastand" (13). Kratt-ee aste 15 serva — järgmine on 5 (para-fi, domovoi-ru, golem-chelm, vaskpea, euphonia-faber, toyol-tuyul); aste mõõdab meie tähelepanu, mitte olulisust (23 hoiatus kehtib).
- **Fakt:** servata kaarte 14: bannik-ru, chert-pomoshchnik, han-zhihe-puulinnud, hephaistos-kolmjalad, heron-aiolipile, jaquet-droz-joonistaja, ktesibios-seadmed, kubold-sorb, leshy, lu-ban-puulind, ovinnik-ru, plon-sorb, snakkur-is, vaucanson-trummimangija. Kolm rühma nagu 23-s: piirikaardid, tehnikaahela asjad ja nõrk teade. Chert-pomoshchnik on ainus tuumakaart ilma servata — slaavi klassikaline krati-vend väärib serva järgmises servakäigus, mitte vaikust.

## Puhastusotsused ja mis puudu on

- Kaardi väljad on md-tekst sõna-sõnalt; parser lisab ainult tuum/piir klassi ja tüübiväljad Tüüp-välja enda sõnadest. Kus Tüüp-väli klassi ei ütle, on klass „märkimata", mitte tuletatud.
- Elustamine/Saamine on kaks välja ühe asja kohta (106 + 40); ühendamine on järgmise puhastuse töö, siin näidatakse mõlemad ausalt.
- Roll on vabatekst (abiline 17, kooselu 6, valvur 3, ülejäänud peaaegu kõik ainukordsed) — rolli filter vajab enne rollide sõnastikku, muidu on filter vale.
- Järgmised sammud järjekorras: (1) aasta välja puhastus kandjaga ajatelje jaoks või uued piirkonnad (Kagu-Aasia süvitsi, Siber, Arktika, Austraalia, Polüneesia) — piirkonnad annavad uusi kaarte, aasta väli uue vaate; (2) arhiivikontrollid (Eesti Rahvaluule Arhiiv krati naise ja kohtujutu kohta, tilberi, toyoli nimed); (3) nõrgad kaardid bajang, luigenaine-selkie jagamine, agathos-daimon; (4) chert-pomoshchnik serv ja rollide sõnastik.
