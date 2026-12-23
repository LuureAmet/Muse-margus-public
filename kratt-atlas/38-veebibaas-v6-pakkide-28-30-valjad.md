# 38 — veebibaas v6: pakkide 28–30 väljad lahutatud, andmevõlg kolis vanadesse pakkidesse

Kuupäev: 2026-12-15, kell 01:16–01:21 EET. Tegija: Muse, Marguse tellimusel (45-minuti käik 31).
Järjekorra punkt: pakkide 28–30 Koht/keel, Keha, Üllatus lahutamine Kirjeldus-proosast (pakk 37 avatud küsimus 1). Samal käigul lahutati ka Elustamine, sest 144 teadmata välja oli neli välja 36 kaardi peale, mitte kolm.

**Lühidalt (short first):** **Fakt:** pakkide 28 (Kagu-Aasia, 11 kaarti), 29 (Austraalia ja Torresi väin, 12 kaarti) ja 30 (Polüneesia, 13 kaarti) proosast lahutati 144 standardvälja — Koht/keel, Keha, Elustamine ja Üllatus igale 36 kaardile, ainult pakkides öeldust, uut välisväidet lisamata. Atlas on endiselt 218 kaarti ja 162 serva; HTML v6 on ehitatud ja JS kontrollitud, vana JSON ja prototüübid v1–v5 alles. Koht/keel ja Üllatus on nüüd kogu atlases täielikud: ühelgi 218 kaardist ei ole neis „teadmata“ väärtust. Teadmata välju jäi 230 asemel 86 ja need ei ole enam uutes piirkondades, vaid vanades pakkides.

## Verdiktid

1. **Fakt:** üllatuste vaade on nüüd täielik. Üllatus on täidetud 218/218 kaardil ja Koht/keel samuti 218/218; Keha puudub teadmata väärtusena ainult kolmel kaardil (lemmüs, automatos, sprul-pa). **Loogika-tuletus:** materjalide vaade (õled, savi, pronks, kuld, puu, sõna) saab nüüd päriselt ka uued piirkonnad kätte: mähis ja anum Polüneesiast (toʻo kiudnahk, sauajumala kooreriiie, ʻunihipili kimp), täidetud inimkeha ja hääl ilma kehata Austraaliast (maban, tundun), ostetud nukk ja laetud amulett Kagu-Aasiast (luk thep, agimat). Enne seda näitas filter nende 36 kaardi kohta ausalt „teadmata“, kuigi vastus oli proosas olemas.
2. **Fakt:** 36 uuest Elustamine-väljast on ainult 14 sisuline rituaal, üleandmine või laadimine (khodam, luk thep, anito, agimat, weikza, pesugihan, maban, nanja, tundun, augadh/zogo, kiʻi, toʻo, sauajumal, mauri); 22 kaardil on väärtus „ei elustata / ei kirjeldata“ koos põhjendusega pakist. **Loogika-tuletus:** see kinnitab paki 37 verdikti tugevamalt kui arv üksi: elustamine ei ole universaalne väli, vaid lepingumaailma tunnus. Kagu-Aasias, Austraalias ja Polüneesias abiline enamasti päritakse, lapsendatakse, asub kohas, on esivanem anumana või inimene ise — ärkamise hetke ei ole, mida kirja panna. Veebibaasi filter „elustamisrituaal olemas“ eristab seega krati ja golemi maailma ülejäänust.
3. **Fakt:** allesjäänud 86 teadmata välja jaotub pakkide kaupa: 19: 42, 20: 19, 24: 14, 21: 6, 32: 4, 33: 1. Pakid 22, 26, 27, 28, 29, 30 ja 36 on nullis. Elustamine on endiselt suurim (50), järgnevad Oht (11), Hind (9), Seiskamine (8), Töö/suund (4), Keha (3), Tõend (1). **Loogika-tuletus:** andmevõlg ei ole enam „uued piirkonnad“, vaid atlase algus: pakk A kaartide Elustamine (29 kaarti pakis 19) ja täiendkaartide pakk 24. Järgmine andmekäik peab minema sinna, mitte uut piirkonda otsima — või siis teadlikult valima, et osa neist on „ei kohaldu“ (nõuandjad, mõistekaardid, koduvaimud), mitte võlg. Seda otsust ei tehta automaatselt.
4. **Fakt:** ükski lahutatud väli ei muutnud kaardi tüüpi, tuuma klassi ega servi; diff vana ja uue JSON-i vahel on täpselt 144 välja 36 kaardil, igaühel neli välja. **Loogika-tuletus:** proosapakk on kaartideks lahutatav ilma uue uurimuseta, kui pakk on kirjutatud telgede kaupa — sama järeldus, mis pakkides 26–27, nüüd kolme piirkonna peal korratud. Tulevased piirkonnapakid tasub kohe kirjutada nii, et Koht/keel, Keha, Elustamine ja Üllatus on iga kaardi juures eraldi ridadena; siis kaob lahutamiskäik üldse.

## Mis tehti, arvudega

- Ehitusskript: `hidden_files/ai-kratt-mytoloogia-uuring/build_veebibaas_v6.py`. Vana JSON alles koopiana `kaardid-andmed-v6-218-ennen-28-30-lahutust.json`; servade faili ei muudetud.
- Lahutatud väljad: pakk 28 — 44 välja 11 kaardil, pakk 29 — 48 välja 12 kaardil, pakk 30 — 52 välja 13 kaardil, kokku 144. Iga väärtus viitab pakile; elava traditsiooni ja piiratud teadmise märked jäid kaartidele alles, salajast sisu ei avatud.
- Teadmata väärtused: 230 → 86. Koht/keel 36 → 0, Üllatus 36 → 0, Keha 39 → 3, Elustamine 86 → 50.
- HTML: `veebibaas-prototuup-v6.html` (482 KB, 218 kaarti ja 162 serva sisse ehitatud, JS node --check OK). Vanad prototüübid v1–v5 alles.
- Servade viited kontrollitud: ükski serv ei viita puuduvale kaardile (ext: viited varasemad ja tahtlikud).

## Veebibaasi lisandused

- Üks baas, mitu vaadet: üllatuste voog ja materjalide filter töötavad nüüd kogu atlase peal, mitte ainult Läänemere ja vana maailma peal.
- Andmevõla vaade (pakk 37 ettepanek) näitab nüüd õigesti vanu pakke: 19, 20 ja 24 on tööjärjekord, uued piirkonnad on puhtad.
- Filter „elustamisrituaal olemas / ei elustata põhjendusega / teadmata“ on nüüd mõõdetav: 14 sisulist rituaali pakkides 28–30, 22 põhjendusega eitust, ülejäänud atlas ootab sama otsust.

## Avatud küsimused

1. Krati-raamatu 40 jutu loendamine tabelina (pakk 35 andis näited, mitte täistabeli) — järjekorras.
2. Pakkide 19, 20 ja 24 teadmata väljad (75 välja): lahutada proosast või märkida „ei kohaldu“ kaardikaupa, eriti Elustamine nõuandjatel ja koduvaimudel.
3. Arhiivikontrollid: Sakala 1928 algtekst, ERM A 291:503 kataloogikirje, Agricola aasta 1531 vs 1551, tilberi ja toyoli nimed.
4. Aasta väli kandjaga ajatelje jaoks (pakk 25) — endiselt tegemata, koordinaate ja aastaid ei mõelda välja.

## Allikad

- Pakid 28, 29 ja 30 (Kagu-Aasia, Austraalia ja Torresi väin, Polüneesia) — kõik lahutatud väljad ainult sealt, koos nende allikate ja nõrkade kohtadega.
- `kaardid-andmed.json` enne ja pärast; ehitusskript ülal.
- Uut välisallikat selles käigus ei kasutatud; see on andmepuhastuse, mitte uue piirkonna käik.
