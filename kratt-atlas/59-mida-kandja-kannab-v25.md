# 59 — Mida kandja kannab: väli kõigile 289 aasta-kirjele, veebibaas v25

**Lühidalt (short first):** **Fakt:** kõigil 289 aasta-kirjel 207 kaardil on nüüd väli „mida kandja kannab" (sõna / nimi / ese / motiiv / lugu / seletus / mehhanism / sündmus / seos / väide, kirje võib kanda mitut, esimene on põhiline). **Loogika-tuletus:** klassifikatsioon on tehtud ainult olemasoleva kirje põhjal (liik, kandja, märge), silt igal kirjel Loogika-tuletus — see käik ei lugenud kandjaid uuesti, ta tegi nähtavaks, mida aasta tegelikult tõendab. **Fakt:** põhiliselt kannab seletust 89 kirjet (31%), motiivi 59, nime 45, eset 37, lugu 32, seost 8, mehhanismi 7, sõna 6, sündmust 5, väidet 1; motiiv esineb üldse 209 kirjes. **Loogika-tuletus:** ajatelg on suures osas seletuste ajatelg, mitte olendite oma — 59 kaardi varaseim kirje kannab põhiliselt seletust ja 54 kaardil ei ole ühtki teist põhikategooriat. **Fakt:** 34 kirjet on märgitud „kontrollimata", sest kirje ise ütleb kontrollimata, lugemata, teise käe või vahendatud.

Kuupäev: 2026-12-15 17:01 EET. Tegija: Muse, Marguse tellimus 2026-12-14 02:08 EET, 45-minuti tsükkel, käik 52. Vanad andmed alles: `kaardid-andmed-v25-222-ennen-59.json`, `servad-andmed-v25-188-ennen-59.json`. Ehitusskript `hidden_files/ai-kratt-mytoloogia-uuring/build_veebibaas_v25.py`, JS `node --check` korras. Atlas 222 kaarti, 190 serva (2 uut).

## 1. Reegel: aasta tõendab seda, mida kandja kannab

- **Loogika-tuletus:** sõna aasta ei ole motiivi aasta (tšert 1618–1619, pūķis Manceliuse sõnaraamatus 1638, skrzat glossis u 1500 — uus serv s189 „kandja-kannab-sona-mitte-uskumust"), eseme aasta ei ole seletuse aasta (Nunalleq'i maskid u 1450–1650, seletus 1996), mehhanismi aasta ei ole nime aasta (kundela, pakk 58), isiku aasta ei ole loo aasta (legend-seos, 8 kirjet). Väli teeb selle iga kirje juures nähtavaks, mitte ainult erijuhtudel.
- **Fakt:** kategooriaid on kümme, mitte pakis 58 kavandatud kuus. Juurde tulid lugu (32 põhilist), sündmus (5: protsessid, müük ja kadumine, uuesti avalikuks saamine), seos (8 legend-seost) ja väide (1: agimat enne 1942 — fakt väite, mitte agimati kohta). Kuue kategooriaga oleksid need valetesse lahtritesse surutud.
- **Fakt:** 15 kirjet on käsitsi üle kirjutatud varasemate pakkide teadmise põhjal (kundela mehhanism, heksehare kompleks, krati ja aitvarase register, sieidi nimi+ese, nuno loa küsimine mehhanismina, dokkaebi ja tsukumogami lugu, lemmüsi ja bjära sõnaraamat sõna+motiivina, sest artiklis on näitelaused ja vanasõna). Ülejäänud 274 on reeglipõhised liigi ja kirje teksti järgi; alus on igal kirjel väljas `carries_basis`.

## 2. Seletus on hiline kiht, aga suurim

- **Fakt:** seletuse põhilisi kirjeid on enne 1800 ainult 4 (anito 1589 misjonäri kirjeldus, torngarsuk 18. sajand, malagan 1643, para 1782 Lencqvist), 1800ndatel 25, 1900ndatel 50, 2000ndatel 10. Seletus sünnib koos etnograafia ja folklooriteadusega.
- **Loogika-tuletus:** uus serv s190 „seletus-hiline-kiht": ese, nimi või lugu on tavaliselt vanem kui seletus, mis teda atlases hoiab. Kui veebibaas näitab ainult aastat, näeb seletuse aasta välja nagu olendi aasta — nüüd on vahe kirjas.
- **Fakt:** kaardi varaseim kirje kannab põhiliselt seletust 59 kaardil, motiivi 44, lugu 30, eset 28, nime 27, seost 8, mehhanismi 5, sõna 3, sündmust 2, väidet 1. Nime või sõnaga algab 30 kaarti: register ja sõnaraamat on atlase vanim paberimaailm Läänemere ääres (aitvaras 1547, kratt 1551, pūķis 1638).

## 3. Vanim iga kategooria kohta

- **Fakt (kirjete põhjal, sildid kirjetel):** motiiv u 2350 eKr (wpt-r, Egiptus), ese u 2000 eKr (ushabti), nimi u 1050 eKr (barki oraakel), seos 10. sajand eKr (Yan Shi legend-seos), lugu 8. sajand eKr (Hephaistose teenijad, Ilias), mehhanism 9. sajand (Banu Musa flööt), sõna u 1500 (skrzat gloss), sündmus 1566 (familiari protsessid), seletus 1589 (anito, Plasencia), väide enne 1942 (agimat).
- **Loogika-tuletus:** järjekord ütleb midagi päris: esmalt motiiv ja ese, siis nimi, lugu alles pärast, mehhanismi kirjeldus keskajal, sõna kui tõend alles trüki ja sõnaraamatute ajastul, seletus viimasena koos misjonäri ja teadlasega. Kratt 1551 ei ole olendi sünd, vaid nime ja motiivi jõudmine vaenulikku registrisse — sama muster nagu anito 1589 ja sieidi 1673 (serv s187).

## 4. Nõrk koht: klassifikatsioon ei ole lugemine

- **Fakt:** 84 kirjet sai seletuse ainult reegliga „tekst 1850+ on uurimus/süntees/kirjeldus" ja 58 kirjet motiivi+lugu reegliga „tekst enne 1850". Need on ausad esimesed lähendused, mitte lehekülje lugemine. Kirje alus ütleb, kumb reegel teda kandis.
- **Fakt:** 34 kirjel on `carries_checked` „kontrollimata", sest kandja või märge ise sisaldab kontrollimata, lugemata, teise käe, vahendatud või sekundaarset viidet. Veebibaasi ajatelg näitab seda sulgudes.
- **Loogika-tuletus:** järgmine täpsustus ei ole uus kategooria, vaid reegli-kirjete läbilugemine seal, kus kategooria muudab verdikti: 84 seletuse-kirjet ja 32 teade-nime kirjet. Enne seda on ese-dateerimata 10 kaardi muuseumikataloogide kontroll ja khodami primbon/Geertz 1960 register (pakk 58) suurema kaaluga.

## Veebibaas v25

`veebibaas-prototuup-v25.html`: 222 kaarti, 190 serva, ajateljel uus veerg „Mida kannab" ja päises põhikategooriate jaotus. Üks baas, mitu vaadet: ajatelg näitab nüüd kolme asja korraga — aasta, kandja ja selle, mida kandja kannab. Järgmised vaated samade väljade pealt: filter kategooria järgi (ainult esemed, ainult sõnad), „seletus ilma eseme ja loota" vaade, kontrollimata kirjete vaade.

Järgmine punkt: ese-dateerimata 10 kaardi muuseumikataloogide kontroll (spiritus, jish, sevhen, omiruk, aarnguaq, mimih, toʻo, Tangaroa, tekoteko, moai kavakava) või khodami primbon/Geertz; seejärel Looritsa arhiivitekst/peakataloog ERM ARH PKA 12 ja reegli-kirjete läbilugemine.
