# Pakk 52 — Makrokatse: gensym murrab Hy, SMT-LIB on vorm ilma keeleta kolmandas tööstuses

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 51 reegel: ilma Marguse otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine. See pakk teeb makrokatse kolme murdega ja S-avaldusformaadi kolmanda tööstuse. Kuum leid: Hy makrotest langes 4/6 peale ühe nime pärast, gensym ei ole Hy tuumas, ja mõlemad gensymit vajanud makrod kukkusid samal põhjusel. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Makrokatse Hy käivitatuna (käivitatud)

- **Fact (mõõdetud):** Hy agendi kuuest makroülesandest töötas käivitatuna neli, when-let, inc, with-open2 ja defonce, väljundid when-let 6 ja None, inc 2, with-open2 hiyo, defonce 7. Tulemus: hidden_files/lisp-uuring/makro-pakk52/hy-tulemus.txt
- **Fact (mõõdetud):** Hy cond threading makro kukkus makro laiendamisel NameError veaga, sest gensym ei ole defineeritud nimi. Tulemus: hidden_files/lisp-uuring/makro-pakk52/hy-tulemus.txt
- **Fact (mõõdetud):** Hy time-it makro kukkus eraldi käivitamisel sama gensym NameError veaga. Tulemus: hidden_files/lisp-uuring/makro-pakk52/hy-tulemus.txt
- **Fact (mõõdetud):** Kindlusmärked olid when-let unsure õige, inc sure õige, with-open2 unsure õige, defonce guessing õige, cond guessing vale ja time-it unsure vale. Tulemus: hidden_files/lisp-uuring/makro-pakk52/tulemus.txt
- **Logic-deduction:** Üks puuduv nimi, gensym, tappis kaks makrot kuuest. Makro kirjutamine vajab hügieeni tööriista ja iga murre annab selle erineva nime või kuju all, Hy imporditava funktsioonina, Fennel ja Janet teiste kujudega.
- **Likely:** Agent teab makro mustrit, aga mitte murde tööriistakasti nime. Muster üldistub treeningandmetest, nimi ei üldistu.

## 2. Fennel ja Janet samade ülesannetega (vaiksemalt)

- **Fact (mõõdetud):** Fenneli agent kasutas when-let ja time-it makros splice kuju unpack funktsiooniga ja gensym sufiksit heksmärgiga, mitte paki 51 koma ja kolme punkti kuju. Tulemus: hidden_files/lisp-uuring/makro-pakk52/tulemus.txt
- **Fact (mõõdetud):** Janeti agent kasutas when-let ja inc makros quasiquote ja splice kuju ning with-open2 makros defer vormi, defonce guessing märgega dyn funktsiooniga. Tulemus: hidden_files/lisp-uuring/makro-pakk52/tulemus.txt
- **Logic-deduction:** Kolme murde gensym on kolm erinevat mehhanismi, Hy imporditav nimi, Fenneli sufiks ja Janeti funktsioon. Hügieen on täpselt koht, kus murded ei ole üks keel.
- **Theory (julgemalt):** Agentruumi vormis ei tohi olla makrosid ega hügieeni küsimust, sest agent eksib seal isegi siis, kui algoritm on õige. EDN andmed ja Python kontrollija jäävad õigemaks kui ükski makroga murre.

## 3. SMT-LIB: vorm ilma keeleta kolmandas tööstuses (vaiksemalt)

- **Fact:** SMT-LIB standardi versiooni 2.0 paber ütleb, et iga avaldis on Common Lispi S-avaldus ja süntaks on lähedane versiooni 1.2 Lisp-põhisele süntaksile. Allikas: http://homepage.divms.uiowa.edu/~astump/papers/smt-2010a.pdf [aste: esmaallikas]
- **Fact:** SMT-LIB initsiatiivi eesmärk oli ühised keeled ja liidesed SMT lahendajatele ning benchmarkide raamatukogu, algus 2003. aastal. Allikas: http://homepage.divms.uiowa.edu/~astump/papers/smt-2010a.pdf [aste: esmaallikas]
- **Logic-deduction:** KiCad trükkplaat, WAT assembler ja SMT-LIB verifitseerimine on kolm tööstust, kus S-avaldus on formaat, mitte keel, mille keegi valis armastusest. Lahter on nüüd kolmekordselt tõestatud muster.
- **Theory (julgemalt):** Väidete vormi pakkumine teistele atlastele saab SMT-LIB argumendi, lahendajad vahetuvad, formaat jääb. Nii peab ka agentruumi vorm üle elama mudelite vahetumise.

## 4. LispBM kuupäev ja vastuväide (vaiksemalt)

- **Fact:** LispBM dokumentatsiooni tabel nimetab versiooni 0.41.0 sildi ja muudatused, aga kuupäeva tabelis ei ole, changelog leht algab versiooniga 0.38.0 kuupäevaga 11. juuli 2026. Allikas: https://www.lispbm.com/documentation.html [aste: projekt]
- **Logic-deduction:** LispBM 0.41.0 kuupäeva vaikus on nüüd viie paki pikkune ja iga uus otsing annab sama tabeli ilma kuupäevata. See on välismaailma vaikus, mitte meie mõõtmise vaikus, ja järjekord ei peaks seda enam iga pakk kordama.
- **Theory (julgemalt):** Vastuväide makrokatsele püsib, üks mudelipere ja iga murre üks agent. Aga kolm katset järjest, pakid 50, 51 ja 52, näitavad sama suunda, algoritm õige, murde erand vale.

## 5. Marguse nurk (vaiksemalt)

- **Logic-deduction:** Otsusepakett ei ole muutunud, värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Makrokatse tulemus tugevdab vormi otsust, EDN andmed ilma makrodeta, ja nõrgendab iga makroga murde valikut agentruumi keeleks.
- **Theory (julgemalt):** Kui Margus lubab ühe paigalduse, on Fenneli käivitamine nüüd kõige informatiivsem, sest Fenneli agent parandas paki 51 splice vea mustrina ja käivitamine ütleks, kas parandus on päris.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 52 kaart makrokatse, SMT-LIB lahtri ja LispBM vaikuse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, LispBM kuupäeva enam ei korrata.
- Tõestamata jäi: Fenneli ja Janeti makrokoodi käivitamine, edu määr teise mudeliperega, Emacs 31.2 ilmumine.
