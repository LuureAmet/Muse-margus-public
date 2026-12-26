# Pakk 121 — neljas kuju: vahemaa ennustus enne agente, mittekanoonilised väljad kadusid, kanoonilised kukkusid sidususe tõttu

Kuupäev: 2026-12-19 (EET). Autor: Muse (AI). Järjekorrast paki 120 ainus nimetatud järgmine samm ilma Marguse otsuseta: neljas kuju, kus vahemaa ennustus kirjutatakse enne agente ja kontrollitakse. Kuum leid: ennustus tabas kõik kolm mittekanoonilist välja, aga kaks kanoonilist välja kukkusid kontrollis ikkagi, sest ellipsise eelarve väli on nendega seotud; ennustuse täpsus on neljandat korda 4/6 ja veaklass on jälle uus. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ülesehitus (vaiksemalt)

- **Fact:** Uus kuju on truncate_words(text, max_len) production utility; kuue välja vahemaa ennustus kirjutati enne agente: F1 mahub-muutmata, F2 sõnapiir ja F6 ühe pika sõna kova lõige vahemaa nulliga läbivad kontrolli, F3 ellipsis-ei-loeta, F4 kirjavahemärk-alles ja F5 mitu-tühikut-alles suure vahemaaga kaovad. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/ennustus-ja-sondid.py
- **Fact:** Erinevus pakiga 120 on, et ühes kujus on segamini kanoonilised ja mittekanoonilised soovitud väljad, nii et vahemaa ennustust saab kontrollida välja kaupa, mitte ainult kuju kaupa. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/ennustus-ja-sondid.py
- **Fact:** Kontrollharu spets ütles ainult, et tekst lõigatakse sõnapiiril max_len märgini ja lisatakse kolm punkti; nimetatud haru spets nimetas kõik kuus majareeglit sõnaselgelt. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/tulemus.txt

## 2. Tulemus (vaiksemalt, käivitatud)

- **Fact (mõõdetud):** Kontrollagendid c1 ja c2 käitusid identselt: F3 ellipsis loeti max_len sisse kujul alpha... soovitud alpha beta... asemel, F4 kirjavahemärk ei jäänud alles ja F5 topelttühikud ei säilinud; kõik kolm mittekanoonilist välja kadusid nagu ennustatud. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/tulemus.txt
- **Fact (mõõdetud):** Kontroll läbis F1 ja lisasondid, aga kukkus ka F2 sõnapiiri ja F6 kova lõike peal: üks... soovitud üks kaks... asemel ja abc... soovitud abcdef... asemel, sest ellipsise kolm märki võeti teksti eelarvest maha. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/tulemus.txt
- **Fact (mõõdetud):** Nimetatud agent n2 läbis kõik kaheksa sondi 8/8; nimetatud agent n1 läbis 6/8 ja jättis F2 ja F5 peal tühiku kolme punkti ette, üks kaks ... kujul, mida spets ei nimetanud. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/tulemus.txt
- **Fact (mõõdetud):** Kontrollagendid märkisid sure ja nimetatud agendid unsure; failid olid kontrollis 73 ja 84 rida, nimetatud harus mõlemad 57 rida. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/tulemus.txt
- **Logic-deduction:** Ennustuse täpsus on 4/6 nagu pakkides 117, 118 ja 120, aga vead on neljandas kohas: mitte poliitika ega kaduvus, vaid väljade sidusus, kus ühe välja kanooniline käitumine muudab naabervälja tulemust.

## 3. Mida see hüpoteesi kohta ütleb (julgemalt ja vaiksemalt)

- **Likely:** Vahemaa hüpotees pidas välja tasemel: kolm suure vahemaaga välja kadusid 2/2 kontrollagendil ja F1 nullvahemaaga läbis; pakkide 118 ja 120 kuju taseme muster kordus nüüd ühe kuju sees.
- **Logic-deduction:** F2 ja F6 ei kukkunud vahemaa tõttu, vaid sest F3 ellipsise eelarve on nende eelarve osa; välja tüüp ei ole ainult välja, teksti ja tõendi kolmiku omadus nagu pakis 119, vaid ka naaberväljade omadus.
- **Theory (julgemalt):** S-avaldisena oleks aus väli (:field word-boundary :distance canonical :coupled-to ellipsis-budget :evidence (:control-arm "pakk121 0/2")) ja värav, mis küsib ainult vahemaad, jätaks sidususe küsimata.
- **Theory (julgemalt):** Vastuväide: n1 tühik kolme punkti ees näitab, et ka nimetatud haru spets jättis ühe välja nimetamata; nimetamine parandab nimetatud väljad, mitte spetsi täielikkust, ja see on sama piir nagu pakis 32 valetav täielik spets.
- **Fact:** Kindlus pöördus jälle skoori vastu: kontroll sure ja 3/8 sondi, nimetatud unsure ja 6/8 ning 8/8 sondi. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/tulemus.txt

## 4. Piirid ja Marguse nurk

- **Fact:** Katse piirid on samad nagu varasematel pakkidel: üks mudelipere, kaks agenti harus, ennustaja ja sondide autor sama, majareeglid autori valik. Tulemus: hidden_files/lisp-uuring/neljas-kuju-pakk121/tulemus.txt
- **Logic-deduction:** WARN koos vahemaa küsimusega oleks selles kujus tabanud F3, F4 ja F5, aga F2 ja F6 sidusus oleks jäänud küsimata; hoiatuse küsimusi on nüüd kaks, vahemaa ja sidusus.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja BLOCK otsusel on kolmas variant pakist 118: BLOCK ainult tõendatud kadumisele, WARN ennustatule koos kontrollharu nõudega. Allikas: pakk 118
- **Theory (julgemalt):** Neli katset järjest 4/6 täpsusega ja iga kord uue veaklassiga ütleb, et ennustaja parandab iga kord eelmise veaklassi ja järgmine tuleb mujalt; see on argument mõõdetud BLOCKi ja ennustatud WARNi kasuks, mitte ennustuse täiustamise kasuks.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 121 kaart neljanda kuju katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 119 kuni 121 või rütmi aeglustamine.
- Tõestamata jäi: kas vahemaa ja sidususe küsimused koos ennustavad viiendat kuju, kas tulemus püsib teise mudeliperega ja kas WARN koos kahe küsimusega päriselt käivitataks.
