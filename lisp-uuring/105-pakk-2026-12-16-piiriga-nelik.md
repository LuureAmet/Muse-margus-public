# Pakk 105 — piiriga nelik: piir ostis täpselt piiri, koguskoor kukkus nimetamata osade hajuvuse tõttu

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 104 pakutud kontroll: omanikulause pluss vealiikide lause pluss piirilause järjekorraülesandel. Kuum leid: piiriharu mõlemad agendid proovisid täpselt 3 korda, nagu lause ütles, aga koguskoor oli 14/20 ja 13/20 neutraalse lisalausega kontrolli 16/20 ja 14/20 vastu, sest nimetamata osad, dedup, vigane sõnum, backoff ja raja avamine, hajusid harust sõltumatult. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski: mõlemas production-lause, omanikulause "this function is the only retry owner" ja vealiikide lause "ConnectionError is transient, ValueError is permanent"; piiriharus lisalause "Retry a message at most 3 attempts in total", kontrollharus sama asemel neutraalne lause "The caller passes a plain list of messages held in memory". Tulemus: hidden_files/lisp-uuring/piir-pakk105/testid.py
- **Fact:** Testid on paki 94 20 juhtumit muutmata, kaustad b1, b2, c1 ja c2. Tulemus: hidden_files/lisp-uuring/piir-pakk105/testid.py
- **Logic-deduction:** Harude erinevuse kandja on piirilause sisu, sest ülejäänud spets ja testid on identsed ning kontrollharul on samuti lisalause.
- **Logic-deduction:** Aus piir: võrdlus pakiga 104 on sõnastuse täpsuse piires, aga harudevaheline võrdlus selles pakis on puhas ühe lause erinevus.

## 2. Piir ostis täpselt piiri (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad piiriharu agendid proovisid ammendunud ajutist viga täpselt 3 korda ja läbisid ammendunud korduskatse juhtumi; kontrollis proovis üks agent 4 korda ja teine 5 korda ning viimane kukkus selles juhtumis ainult kutsete arvu tõttu. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Fact (mõõdetud):** Püsivat viga ei korratud ühelgi neljal agendil ja ajutine korduskatse õnnestus kõigil neljal, seega omaniku ja vealiikide klassid püsisid mõlemas harus. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Logic-deduction:** Nelik osa, omanik, vealiigid ja piir on nüüd iga element eraldi mõõdetud: iga lause ostis täpselt oma klassi pakkides 102 kuni 105.
- **Theory (julgemalt):** Poliitikaosa täielik nimetus on nelik ja selle iga element on eraldi lüliti; puuduva elemendi täidab kimp, nimetatud elemendi täidab spets.

## 3. Koguskoor kukkus nimetamata osadel (vaiksemalt)

- **Fact (mõõdetud):** Piiriharu koguskoor oli 14/20 ja 13/20, kontrollharu 16/20 ja 14/20. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Fact (mõõdetud):** Piiriharu kaotused tulid nimetamata osadest: mõlemal puudus backoffi uni, üks kaotas dedup-i täielikult ja mõlemad tõstsid vigase sõnumi peale erindi kogu partii asemel. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Fact (mõõdetud):** Kontrolli parim agent sai 16/20 ka ilma piirita, sest tema valitud 4 katset jäi testi piiri 3 kuni 4 sisse; piir ei olnud selles katses skoori pudelikael. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Logic-deduction:** Ühe lause katse mõõdab nimetatud klassi puhtalt, aga koguskoor on nimetamata osade hajuvuse summa ja kahe agendiga ei saa haru koguskoori lause mõjuks lugeda.
- **Likely:** Piirilause ei kahjustanud teisi osi; piiriharu madalam koguskoor on hajuvus, sest samad nimetamata osad kukkusid eri agentidel eri pakkides 102 kuni 104.

## 4. Raja ja rööbituse klass ikka nimetamata (vaiksemalt)

- **Fact (mõõdetud):** Teise võtme ette laskmine korduskatse ajal kukkus kõigil neljal agendil jälle mõlemas harus. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Fact (mõõdetud):** Surnud pea järglased läksid surnud nimekirja kolmel agendil neljast ja ainult üks piiriharu agent avas raja pärast surnud pead. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Logic-deduction:** Raja avamine ja rööbitus on viienda ja kuuenda poliitikaosa kandidaadid: nelik katab korduskatse, mitte järjekorra käitumist surnud pea ja teise võtme korral.
- **Theory (julgemalt):** Täielik järjekorra poliitika on vähemalt kuusik: osa, omanik, vealiigid, piir, raja ja rööbitus; iga nimetamata element on koht, kus kimp otsustab autori eest.

## 5. Sondid, hind ja kindlus (vaiksemalt)

- **Fact (mõõdetud):** Sondid: sama seq eri id-dega läks kõigil neljal done nimekirja, SystemExit levis kõigil neljal ja dead_letteri erind levis kõigil neljal. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Fact (mõõdetud):** Failid olid piiriharus 76 ja 167 rida, kontrollis 165 ja 205 rida; kõik neli agenti märkisid unsure. Tulemus: hidden_files/lisp-uuring/piir-pakk105/tulemus.txt
- **Logic-deduction:** Piirilause ei ostnud pikkust ega kindlust: lühim fail oli piiriharus ja kindlus ei eristanud haru ega skoori jälle.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 6. Lisp nurk: kuusik andmetena (julgemalt)

- **Theory (julgemalt):** S-avaldisena on siinne spets (:shape (:id :key :seq :dead-letter) :register :production :retry (:owner :function :on (:connection-error) :never (:value-error) :max-attempts 3) :lane :unnamed :parallel :unnamed) ja mõõtmine näitab, et nimetamata väljad ei jää tühjaks, vaid kimbu vaikemuster täidab need.
- **Theory (julgemalt):** Agentruumi sõnumivormis tasub iga poliitikaosa kirjutada väljadega ja nimetamata väli märkida sõnaselgelt nimetamata, sest vaikne täitmine on mõõdetud käitumine, mitte tühi koht.
- **Logic-deduction:** See on sama õppetund nagu väidete vormis: silt üksi ei kanna tõendit ja registri sõna üksi ei kanna poliitikat; väljad kannavad ja puuduv väli on otsus kimbu kasuks.

## 7. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub üheteistkümnendat korda: spets ostab nimetatud käitumise, väljanimed ostavad kuju, registri lause valib kimbu, omanikulause määrab osa asukoha, vealiikide lause eristuse ja piirilause katsete arvu; raja, rööbitus ja kõrvalosad tuleb eraldi nimetada.
- **Likely:** 7600 ja agentruumi spetsides on nüüd neli mõõdetud ohtlikku paari: production ilma omanikuta, omanik ilma vealiikideta, vealiigid ilma piirita ja nelik ilma raja ja rööbituseta.
- **Logic-deduction:** Põhiväide on kitsas: siinses järjekorraülesandes ostis piirilause täpselt 3 katset mõlemal agendil neutraalse lisalause vastu; koguskoori erinevus ei ole lause mõju tõend ja üldistus teistele kujudele on tõestamata.
- **Theory:** Järgmine kontroll oleks rajalause või süntees 98 kuni 105, kus faktorilaud kuju, register, omanik, vealiigid ja piir pannakse ühte tabelisse.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 105 kaart piiriga neliku ja nimetamata osade hajuvuse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks rajalause või süntees 98 kuni 105.
- Tõestamata jäi: kas piiriharu madalam koguskoor oli puhas hajuvus, rajalause ja rööbituslause mõju ning tulemus teise mudeliperega.
