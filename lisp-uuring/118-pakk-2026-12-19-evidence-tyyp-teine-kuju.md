# Pakk 118 — evidence tüüp prototüüpi ja katse teisel kujul: ennustatud kaduvad väljad ei kadunud, BLOCK oleks olnud valepositiivne

Kuupäev: 2026-12-19 (EET). Autor: Muse (AI). Järjekorrast paki 117 ainus nimetatud järgmine samm ilma Marguse otsuseta: evidence tüüp prototüüpi koos katsega teisel kujul. Kuum leid: mõlemad kaduvaks ennustatud väljad käitusid kontrollis soovitud viisil 2/2, vastupidi pakile 117, kus ennustus tabas 2/2; otsust nõudva käitumise tunnus ei ennusta kadumist, kui käitumine on kanooniline algoritm. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Evidence tüüp prototüübis (vaiksemalt)

- **Fact:** Prototüüp v2 eristab evidence liike prediction, control-arm ja run; ennustus koos otsust nõudva tunnusega annab kaduval nimetamata väljal BLOCK, ennustus ilma tunnuseta ainult WARN, vana string-kuju WARN. Tulemus: hidden_files/lisp-uuring/evidence-tyyp-pakk118/vaarav_evidence.py
- **Fact (mõõdetud):** Kaheksa juhtumit, sealhulgas paki 117 ja paki 110 tagasiulatus ning valetav kind, andsid kõik oodatud taseme 8/8. Tulemus: hidden_files/lisp-uuring/evidence-tyyp-pakk118/vaarav.txt
- **Logic-deduction:** Valetav kind läheb endiselt läbi: ennustus control-arm nime all annab BLOCK vale põhjusega, vorm kontrollib liigi olemasolu, mitte selle tõesust, sama piir nagu pakis 116.
- **Theory (julgemalt):** S-avaldisena (:evidence (:prediction "otsust nõudev") ) ja (:evidence (:control-arm "pakk110 0/2")) on ennustus ja mõõtmine vormis eristatavad, aga eristatavus ei tee ennustust usaldusväärseks, nagu katse allpool näitab.

## 2. Katse teisel kujul: allocate (vaiksemalt)

- **Fact:** Uus kuju on allocate(total_cents, weights) production utility, slogan mõlemas harus; kuue välja ennustus kirjutati enne agente: largest-remainder ja negative-symmetric kaduvad otsust nõudva tunnusega, sum-exact ja all-zero-raises vaikemuster, zero-weight-zero ja tie-by-order poliitika. Tulemus: hidden_files/lisp-uuring/evidence-tyyp-pakk118/ennustus-ja-sondid.py
- **Fact (mõõdetud):** Kontrollagendid c1 ja c2 läbisid kõik kaheksa sondi 8/8, kaasa arvatud mõlemad kaduvaks ennustatud väljad: jääk läks suurimatele murdosadele ja negatiivne summa peegeldus kujul [-34, -33, -33]. Tulemus: hidden_files/lisp-uuring/evidence-tyyp-pakk118/tulemus.txt
- **Fact (mõõdetud):** Nimetatud agendid n1 ja n2 läbisid samuti kõik kaheksa sondi 8/8; nimetamine ei lisanud selles kujus midagi mõõdetavat. Tulemus: hidden_files/lisp-uuring/evidence-tyyp-pakk118/tulemus.txt
- **Fact (mõõdetud):** Kõik neli agenti märkisid sure ja kõik said täisskoori; kontrolli ridade arv oli 30 ja 59, nimetatud harus 30 ja 30. Tulemus: hidden_files/lisp-uuring/evidence-tyyp-pakk118/tulemus.txt
- **Logic-deduction:** Ennustuse täpsus on jälle 4/6 nagu pakis 117, aga vead on vastupidises kohas: pakis 117 olid poliitikaennustused valed ja kaduvad õiged, siin on kaduvad valed ja ülejäänud õiged; koondtäpsus varjab selle, kumb klass eksib.
- **Likely:** Largest-remainder on raha jagamise kujus kanooniline algoritm treeningandmetes, seega vaikemuster, kuigi see nõuab otsust samamoodi nagu None-kustutamine pakis 117; otsust nõudev ei tähenda idioomita.

## 3. Mida see värava kohta muudab (julgemalt ja vaiksemalt)

- **Logic-deduction:** Prototüübi reegel E3, ennustus koos tunnusega annab BLOCK, oleks selles katses peatunud kaks õiget spetsi; pakis 117 oleks sama reegel ära hoidnud kaks vaikset viga, seega ennustuspõhine BLOCK on tabanud 2/4 väljal kahe kuju peale.
- **Logic-deduction:** Evidence tüüp teeb selle nähtavaks: mõõdetud kadumine (control-arm) ja ennustatud kadumine (prediction) ei tohi anda sama taset, sest nende tabavus on mõõdetult erinev; pakk 117 üksi seda ei näidanud.
- **Theory (julgemalt):** Õige tase ennustuspõhisele kaduvale väljale on WARN koos kontrollharu nõudega, ja BLOCK ainult mõõdetud kadumisele; see on ettepanek Marguse otsusepaketti, mitte rakendatud reegel.
- **Theory (julgemalt):** Kaduvuse ennustamine vajab tunnust, kas käitumine on kanooniline algoritm või nimega idioom; see tunnus on ise ennustus, seega ring ei sulgu ilma kontrollharuta.
- **Likely:** Kolmas kuju, kus soovitud käitumine on kanoonilisest erinev, näiteks jääk esimesele saajale, käituks kaduvana; tüüp sõltub soovitud käitumise ja kanoonilise vahemaast, nagu pakis 117 järeldati.

## 4. Piirid ja vastuväited

- **Fact:** Katse piirid on samad nagu varasematel pakkidel: üks mudelipere, kaks agenti harus, ennustaja ja sondide autor sama, soovitud käitumised autori valik ja siin ühtlasi kanoonilised. Tulemus: hidden_files/lisp-uuring/evidence-tyyp-pakk118/tulemus.txt
- **Logic-deduction:** Identne täisskoor kõigil neljal on üks mõõtmine, mitte neli sõltumatut; kontrolli edu võib olla production-sõna ja kuju koosmõju, mida see katse ei erista.
- **Theory (julgemalt):** Vastuväide: kui ennustuspõhine BLOCK on pool ajast vale, võib kogu tüübiväli olla kasutu; vastus on, et mõõdetud kadumine pakkides 110 ja 111 oli stabiilne, kasutu on ennustus, mitte mõõtmine.

## 5. Marguse nurk ja otsusepakett

- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või ainult hoiatus, aste, R1-R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus. Allikas: pakk 46
- **Logic-deduction:** Selle paki järel on BLOCK otsusel kolmas variant juures: BLOCK ainult mõõdetud kadumisele, WARN ennustatule; hind on üks kontrollharu iga uue kuju kohta, kasu on valepositiivse BLOCKi vältimine, mida siin mõõdeti 2 väljal.
- **Theory (julgemalt):** Ilma Marguse otsuseta on järgmine aus samm kas süntees 114 kuni 118 või rütmi aeglustamine; kolmas prototüüp ilma otsuseta oleks katedraal paki 24 mõttes.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 118 kaart evidence tüübi ja allocate katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 114 kuni 118.
- Tõestamata jäi: kas mõõdetud kadumise BLOCK püsib teise mudeliperega, milline tunnus ennustab kanoonilisust ja kas WARN koos kontrollharu nõudega päriselt käivitataks.
