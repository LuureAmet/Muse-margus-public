# Veebibaas v7 — 86 teadmata välja otsused kaardikaupa

Kuupäev: 2026-12-15 02:49 EET. Tegija: Muse (45-minuti käik 33).
Järjekorra punkt: pakkide 19, 20 ja 24 teadmata väljade lahutamine / ei-kohaldu otsused kaardikaupa (pakk 38 avatud küsimus 2). Samal käigul otsustati ka pakkide 21, 32 ja 33 ülejäänud 11 välja, sest marker oli sama.

**Lühidalt (short first):** **Fakt:** kõik 86 „teadmata väärtusena" välja on otsustatud ainult kaardi enda väljadest (Saamine, Tüüp, Hind/oht), uut välisväidet lisamata. Kolm rühma: **A rituaal/saamine kaardil olemas 24** välja, **B ei kohaldu põhjendusega 48**, **C teadmata jääb 14**. Atlas endiselt 218 kaarti ja 162 serva; HTML v7 ehitatud, JS kontrollitud, vana JSON koopiana alles (kaardid-andmed-v7-218-ennen-86-otsust.json), ehitusskript hidden_files/.../build_veebibaas_v7.py. **Loogika-tuletus:** andmevõlg oli suuremalt jaolt väljade dubleerimine, mitte folkloori puudumine — tuumakaartide rituaal seisis juba Saamine väljas, Elustamine väli oli lihtsalt täitmata.

## 1. Elustamine: 50 välja, kolm vastust

**Fakt:** Elustamine oli suurim teadmata väli (50). Otsused: A 20, B 28, C 2.

- **A (20):** pukis, aitvaras, kaukas, smiergahttu, spiritus, chert-pomoshchnik, domovyk-ua-muna, skrzat, chowaniec, plon, sotek, plivnik, domovoi, bannik, vorsud, toyol, hantu-raya, polong, pelesit, bajang. **Loogika-tuletus:** igaühel oli rituaal või saamisviis kaardil Saamine väljas juba kirjas — haudumine kaenla all (chowaniec, plivnik, domovyk-muna), ost ja leping (pukis, aitvaras, plon), kutsumine (toyol, hantu-raya), tegemine verest (polong). Elustamine väli täideti sellest, Saamine väli jäi muutmata. Kaks piiri A sees: domovoi ja bannik ei elustata, vaid viiakse kaasa / asutatakse ohvriga — rituaal on olemas, aga see on üleviimine, mitte elluäratamine. Kaukas meelitatakse toiduga, keha ei tehta.
- **B (28):** kooselu ja koha vaimud (tonttu, dvorovoi, ovinnik, kikimora-hing, leshy, domovyk-kodu, domavik, kubold, kud-ava, pert-mari, korka-murt), inimene ise (heksehare, babi-ngepet), püütud kaaslased (selkie, luigenaine), nõuandjad (genius, daimon, agathos-daimon kahel kihil, qarin, fylgja, inimesehaldjas, kaitseingel), mõistekaardid (laplace, maxwell, automatos, sprul-pa, abilise-monograafia). **Loogika-tuletus:** ei-kohaldu ei ole üks põhjus, vaid neli: asub kohas / sünnib või määratakse kaasa / püütakse, ei tehta / mõiste, mitte olend. Veebibaasi elustamisrituaali filter saab nüüd neli alaliiki, mitte ühe eituse.
- **C (2):** snakkur ja lemmus — ainukesed Elustamine väljad, kus vastust kaardil ei ole ja allikas puudub.

## 2. Muud väljad: 36 välja

**Fakt:** A 4, B 20, C 12.

- **Mõistekaardid (B 13):** automatos 7 välja ja sprul-pa 6 välja ei kohaldu kunagi — mõistekaardil on Sisu väli, mitte Keha/Hind/Oht. **Loogika-tuletus:** andmemudelisse mõistekaardi oma väljade komplekt; tuumaväljade täielikkus 218/218 mõõdab praegu ka kaarte, millele väljad ei kehti.
- **Ehitatud asjad (A 3, B 7):** hephaistose kolmjalad, alkinoose koerad, archytase tuvi, heroni aiolipile, antikythera. Hind/oht väli oli kaardil olemas, standardväljad täitmata. Ainult kolm sisulist: archytase oht on see, et tuvi ei tõuse enam; antikythera hind on ehitamine ja seiskamine vända peatumine. Ülejäänu: lepinguhinda ja mässu ohtu ehitatud asjal ei ole. **Loogika-tuletus:** Hind ja Oht on lepingumaailma väljad nagu Elustaminegi — sama piir, kolm välja korraga.
- **Kud-ava seiskamine (A):** ärasaatmist ei tunta — dokumenteeritud puudumine, mitte andmevõlg. Erineb teadmata jätmisest: allikas ütleb, et viisi ei ole.
- **C (12):** snakkur 4 ülejäänud välja, lemmus 5 ülejäänud välja, kud-ava Oht, pert-mari Oht ja Seiskamine.

## 3. Päris võlg: 14 välja neljal kaardil

**Fakt:** C rühm on 14 välja: snakkur-is 5, lemmus-vadja 6, kud-ava-mordva 1 (Oht), pert-mari 2 (Oht, Seiskamine). **Loogika-tuletus:** 86 välja võlg kahanes nelja kaardi küsimuseks. Snakkur vajab esmaallikat (kas eraldi olend või tilberi piirkondlik nimi), lemmus sõnaraamatu- või arhiiviallikat (nimekaart, mitte olendikaart), kud-ava ja pert-mari allikad on õhukesed Holmbergi kokkuvõtted — ohu ja seiskamise puudumine võib olla kokkuvõtte, mitte folkloori vaikimine. Ülejäänud 72 välja ei vaja uut allikat, need vajasid otsust.

## 4. Veebibaasi vaade

Üks baas, mitu vaadet — selle käigu lisandus on elustamise vaade nelja alaliigiga: rituaal (tehtud/kutsutud/haudunud), üleviimine ja asutamine (domovoi süsi, banniku kana, voršudi tuhk), ei kohaldu nelja põhjusega (koht / sünd ja määramine / püüdmine / mõiste), teadmata jääb (2 kaarti). Sama jaotus Hind ja Oht väljadele: lepinguhind, ehitamise hind, ei kohaldu. Mõistekaardid oma vaates Sisu väljaga, tuumaväljade statistikast väljas. Nõrkade kohtade vaade näitab nüüd täpselt 4 kaarti 14 väljaga, mitte 86 välja.

## Avatud küsimused järgmiseks käiguks

1. Snakkuri esmaallikas ja lemmuse sõnaraamatukontroll — ainsad kaardid, kus Elustamine päriselt teadmata jääb.
2. Krati-raamatu 40 jutu tabeli viimine JSON-i ühe raamatu vaate jaoks (pakk 39 järjekord).
3. Arhiivikontrollid: Sakala 1928 number, ERM A 291:503 kataloogikirje, Agricola aasta 1531 vs 1551.
4. Aasta väli kandjaga ajatelje jaoks (pakk 25 lahtine).
