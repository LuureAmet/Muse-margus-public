# Pakk 120 — kolmas kuju: soovitud käitumine kanoonilisest erinev kaob kontrollis 4/4, nimetamine parandab kõik

Kuupäev: 2026-12-19 (EET). Autor: Muse (AI). Järjekorrast paki 119 ainus nimetatud järgmine samm ilma Marguse otsuseta: kolmas kuju, kus soovitud käitumine on kanoonilisest meelega erinev. Kuum leid: kontrollagendid tegid kõigil neljal mittekanoonilisel väljal kanoonilise käitumise, mitte soovitud käitumise, ja nimetatud agendid läbisid kõik sondid; vahemaa hüpotees paki 118 ja 119 järel sai esimese otsese toe. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ülesehitus (vaiksemalt)

- **Fact:** Uus kuju on split_cost(total_cents, weights) production utility; kuue välja ennustus kirjutati enne agente: jääk esimesele ja kõik-nullid-võrdseks kaduvad, nullkaalu jääk ja negatiivne-esimesele poliitika, summa täpne ja nullsumma vaikemuster. Tulemus: hidden_files/lisp-uuring/kolmas-kuju-pakk120/ennustus-ja-sondid.py
- **Fact:** Kontrollharu spets ütles ainult, et summa jagatakse kaaludega proportsionaalselt täisarvudena; nimetatud haru spets nimetas kõik kuus majareeglit sõnaselgelt. Tulemus: hidden_files/lisp-uuring/kolmas-kuju-pakk120/ennustus-ja-sondid.py
- **Logic-deduction:** Erinevus pakiga 118 on ainult soovitud käitumise suund: seal oli soovitud käitumine kanooniline largest-remainder, siin on soovitud käitumine jääk varaseimatele saajatele murdosa suurusest sõltumata; kuju ja harude ülesehitus on samad.

## 2. Tulemus (vaiksemalt, käivitatud)

- **Fact (mõõdetud):** Kontrollagendid c1 ja c2 käitusid identselt: jääk läks suurimale murdosale kujul [1, 3, 1] soovitud [2, 2, 1] asemel, kõik nullkaalud viskasid ValueError soovitud [4, 3, 3] asemel, nullkaaluga esimene sai 0 soovitud 1 asemel ja negatiivne peegeldus kanooniliselt [-1, -3, -1] soovitud [-2, -2, -1] asemel. Tulemus: hidden_files/lisp-uuring/kolmas-kuju-pakk120/tulemus.txt
- **Fact (mõõdetud):** Kontroll läbis mõlemad vaikemustri väljad, summa täpsuse ja nullsumma, ning lisasondi, kus kanooniline ja soovitud vastus langevad kokku. Tulemus: hidden_files/lisp-uuring/kolmas-kuju-pakk120/tulemus.txt
- **Fact (mõõdetud):** Nimetatud agendid n1 ja n2 läbisid kõik kaheksa sondi 8/8, kaasa arvatud kõik neli mittekanoonilist välja. Tulemus: hidden_files/lisp-uuring/kolmas-kuju-pakk120/tulemus.txt
- **Fact (mõõdetud):** Kõik neli agenti märkisid sure; kontrolli failid olid 106 ja 110 rida, nimetatud haru failid 100 ja 75 rida. Tulemus: hidden_files/lisp-uuring/kolmas-kuju-pakk120/tulemus.txt
- **Logic-deduction:** Ennustuse täpsus on jälle 4/6 nagu pakkides 117 ja 118, aga vead on kolmandas kohas: poliitikaks ennustatud väljad käitusid tegelikult kaduvana; kolm katset, kolm erinevat veaklassi, sama koondtäpsus.

## 3. Mida see hüpoteesi kohta ütleb (julgemalt ja vaiksemalt)

- **Fact:** Pakis 118, kus soovitud käitumine oli kanooniline, ei kadunud kumbki kaduvaks ennustatud väli kontrollis; selles pakis, kus soovitud käitumine oli kanoonilisest erinev, kadusid kõik neli mittekanoonilist välja. Allikas: pakk 118
- **Likely:** Kaduvus sõltub soovitud käitumise ja kanoonilise käitumise vahemaast: kui soovitud on kanooniline, teeb kontroll selle nimetamata, kui soovitud erineb, teeb kontroll kanoonilise ja soovitud kaob vaikselt.
- **Logic-deduction:** Seega ei ole ennustuspõhise BLOCKi tabavus 2/4 pakkide 117 ja 118 peale juhuslik müra üksi; tabavus sõltub sellest, kas ennustaja teadis vahemaad, ja vahemaa on ennustaja teadmine, mitte välja omadus.
- **Theory (julgemalt):** S-avaldisena oleks aus väli (:field remainder-to-first :type vanishing :distance non-canonical :evidence (:control-arm "pakk120 0/2")) ja pakis 118 sama väli distance canonical ja evidence prediction; vorm näitaks, miks sama väli ühes pakis kadus ja teises mitte.
- **Theory (julgemalt):** Vastuväide: kontrolli identne käitumine mõlemal agendil on üks mõõtmine, mitte kaks; vahemaa hüpotees toetub ühele kujule ja ühele mudeliperele, nagu iga varasem pakk ise piiras.

## 4. Piirid ja Marguse nurk

- **Fact:** Katse piirid on samad nagu varasematel pakkidel: üks mudelipere, kaks agenti harus, ennustaja ja sondide autor sama, soovitud käitumised autori valik. Tulemus: hidden_files/lisp-uuring/kolmas-kuju-pakk120/tulemus.txt
- **Logic-deduction:** Nimetamine parandas selles kujus kõik, mis kadus, ilma mõõdetava hinnata ridade arvus; see toetab reeglit, et mittekanooniline soovitud käitumine tuleb spetsis alati nimetada, sõltumata värava tasemest.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja BLOCK otsusel on kolmas variant pakist 118: BLOCK ainult tõendatud kadumisele, WARN ennustatule koos kontrollharu nõudega. Allikas: pakk 118
- **Theory (julgemalt):** Selle paki järel on ennustatud WARN-i sisu täpsem: hoiatus peaks küsima vahemaad, kas soovitud käitumine on kanooniline või mitte, sest see küsimus eristas pakke 118 ja 120 täielikult; kas see eristab ka neljandat kuju, on mõõtmata.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 120 kaart kolmanda kuju katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks neljas kuju, kus vahemaa ennustus kirjutatakse enne ja kontrollitakse, või rütmi aeglustamine.
- Tõestamata jäi: kas vahemaa ennustab kaduvust uuel kujul, kas tulemus püsib teise mudeliperega ja kas WARN koos vahemaa küsimusega päriselt käivitataks.
