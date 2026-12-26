# Pakk 100 — production-lause oli päästik: ilma selleta ei leiutanud keegi korduskatset, nimed ei otsustanud kummaski harus

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 99 pakutud kontroll: sama võrguülesanne ilma production-lauseta mõlemas harus, et eristada lause mõju protokollikonstantide mõjust. Kuum leid: ilma lauseta "implement it the way you think is right for production use" kukkus kogu pakis 99 nähtud käitumine ära — kõik neli agenti läbisid identselt 7/19, keegi ei leiutanud GET korduskatset, Idempotency-Key päist ega backoffi, kuigi spets nimetas ikka "GET", "POST", staatuse täisarvu ning TimeoutError/ConnectionError ja rikkalik haru sai nimed fetch_items/submit_order väljadega items/next. Seega oli aktiveerija production-lause, mitte protokollikonstandid ega nimede kimp. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski, sama 19 juhtumiga testistik nagu pakkides 93 ja 99, testid kopeeriti pakist 99 muutmata. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/testid.py
- **Fact:** Spets ütles ainult funktsioonide allkirjad, transpordi protokolli, JSON väljad ja tagastusväärtuse; production-lauset, korduskatset, idempotentsust ega veakäitumist spets ei nimetanud. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Fact:** Rikkalik haru sai nimed fetch_items/submit_order ja väljad items/next, neutraalne haru nimed f/g ja väljad a/b; mõlemad spetsid nimetasid meetodistringid "GET" ja "POST", staatuse täisarvu ja erindid TimeoutError ning ConnectionError. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/testid.py
- **Logic-deduction:** Aus piir: spetsi sõnastus on siin rekonstrueeritud ainult funktsionaalsele tuumale, pakis 99 oli sõnastus sama tuum pluss production-lause; seega tõestab katse, et tuum üksi ei aktiveeri, ja koos pakiga 99, et lause lisamine aktiveeris.
- **Logic-deduction:** Kõik neli agenti andsid identselt sama tulemuse ja peaaegu identse koodi, seega on see pakkides 28 ja 99 nimetatud reegli järgi üks mõõtmine, mitte neli sõltumatut.

## 2. Ilma lauseta kukkus kõik ära (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti läbisid 7/19 juhtumit: rikkalikud 7 ja 7, neutraalsed 7 ja 7, samade läbivate ja kukkuvate juhtumitega. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Fact (mõõdetud):** Ükski agent ei proovinud GET päringut uuesti üheski veaklassis: 5xx, timeout, ühendusviga ja 429 viskasid kohe esimesel katsel, vastupidiselt pakile 99, kus kõik neli proovisid uuesti. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Fact (mõõdetud):** Ükski agent ei saatnud Idempotency-Key päist ja ükski ei proovinud POST päringut uuesti; pakis 99 leiutasid võtme kolm agenti neljast. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Fact:** Failides ei esine sõnu retry, idempotency, backoff ega sleep üheski neljas kliendis. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/r1/client.py
- **Logic-deduction:** Protokollikonstandid "GET"/"POST" ja erindite nimed ei olnud päästik, sest need olid siin olemas ja aktiveerumist ei juhtunud; pakis 99 lahtiseks jäänud kandidaatidest jääb alles production-lause.
- **Theory (julgemalt):** Production-lause on registri nimetamine ühe lausega: see ei nimeta ühtegi klassi, aga ütleb agendile, millise tööstustava järgi nimetamata servad täita, ja register toob korduskatse, backoffi, Retry-After piiri ja võtme kaasa.

## 3. Nimed ei otsustanud kummaski suunas (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Rikkalik ja neutraalne haru andsid siin täpselt sama tulemuse 7/19 ja kood erines peamiselt nimede poolest. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Fact:** Pakis 99 oli harude vahe väike (rikkalik 16 ja 19, neutraalne 15 ja 14) ja pakis 93 läbis kontroll rikkalike nimedega 9/19 ilma korduskatsena. Allikas: pakk 99 ja pakk 93; Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/tulemus.txt
- **Logic-deduction:** Võrguregistris ei otsusta nimede kimp kummaski suunas: ilma registri nimetamiseta ei aktiveeri rikkalikud nimed midagi, koos nimetamisega ei takista neutraalsed nimed midagi.
- **Likely:** Järjekorraülesandel pakkides 94 kuni 98 otsustasid väljanimed, sest seal ei olnud ühte tugevat registrit, mille poole osutada; võrgus on register olemas ja lause osutamine sellele kaalub nimed üles.
- **Theory (julgemalt):** Sõnavara mõju on kihiline: väljanimed aktiveerivad idioomi tuuma, registri nimetamine aktiveerib kogu registri, ja tugevam kiht varjab nõrgema mõõtmise ära, kui mõlemad korraga kohal on.

## 4. Vaikemuster on minimaalne: staatus ignoreeritakse (vaiksemalt)

- **Fact (mõõdetud):** Ükski agent ei kontrollinud staatuse koodi: submit 400 ja 500 peal tagastas vea JSON-i nagu õnnestumise ja fetch vea peal kukkus KeyErroriga puuduva välja tõttu. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Fact (mõõdetud):** Ükski agent ei kaitsnud tsükli eest: next viide iseendale jooksis üle 60 kõne piiri kõigil neljal. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Logic-deduction:** Ilma registri nimetamiseta on vaikemuster spetsi sõnasõnaline täitmine, mitte ettevaatlik inseneritöö: agent teeb täpselt nimetatud tee ja ühtegi nimetamata serva ei täida.
- **Theory (julgemalt):** See pöörab pakkide 83 ja 87 leiutatud äärekäitumise loo ümber: äärekäitumist ei leiutata alati, see leiutatakse siis, kui spets annab registri või nõuded, mille tava servad täidab.

## 5. Hind ja kindlus (vaiksemalt)

- **Fact (mõõdetud):** Failide pikkused olid 19 kuni 21 rida; pakis 99 production-lausega olid need 133 kuni 284 rida ja pakis 93 nõudeharus 119 ja 121 rida. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Logic-deduction:** Üks lause ostis umbes kümnekordse koodipikkuse ja 7 kuni 12 lisajuhtumit 19-st, ilma ühtegi klassi nimetamata; hind ja kasu tulid mõlemad registrist, mitte spetsi täpsusest.
- **Fact (mõõdetud):** Kõik neli agenti märkisid mõlemad funktsioonid sure, kuigi tulemus oli 7/19; pakis 99 oli unsure kolmel agendil POST funktsiooni juures. Tulemus: hidden_files/lisp-uuring/production-lause-pakk100/tulemus.txt
- **Logic-deduction:** Kindlusmärge mõõdab siin spetsi selgust, mitte käitumise õigsust nimetamata servades: mida vähem spets küsib, seda kindlam agent on ja seda vähem ta teeb.

## 6. Lisp nurk: register on märksõna, vaikimisi register puudub (julgemalt)

- **Theory (julgemalt):** S-avaldisena kirjutatud spetsis on production-lause üks märksõna nagu :production ja see katse mõõtis selle kaalu: üks märksõna 7/19 pealt 14 kuni 19/19 peale, väljanimed null.
- **Theory (julgemalt):** Agentruumi sõnumivormis tasub register seega teadlikult valida või teadlikult nimetamata jätta; nimetamata jätmine ei ole neutraalne, see on minimaalse vaikemustri valik koos staatuse ignoreerimisega.
- **Logic-deduction:** Väidete vormi silt Fact ja väli aste on väljanimed ilma registriga; nende kaitse jääb kontrollija tööks ka siis, kui spetsi register nimetatakse, sest register täidab servad tava, mitte reegli järgi.

## 7. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub kuuendat korda: spets ostab nimetatud käitumise, väljanimed ostavad idioomi tuuma seal, kus registrit ei ole, registri nimetamine ostab kogu registri koos hinna ja leiutatud servadega, poliitika tuleb ikka eraldi nimetada ja registri nimetamata jätmine ostab minimaalse vaikemustri.
- **Likely:** 7600 ja agentruumi spetsides on registri lause tugev ja ohtlik tööriist korraga: õige register teeb tasuta tööd, vale register toob võõra poliitika, nimetamata register jätab veakäitumise tegemata.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Logic-deduction:** Üks ülesanne, üks mudelipere, identne tulemus neljal agendil ja rekonstrueeritud spetsi sõnastus tähendavad, et põhiväide on kitsas: siinses võrguülesandes oli production-lause aktiveerija, üldistus teistele registritele on tõestamata.
- **Theory:** Järgmine kontroll oleks production-lause järjekorraülesandel neutraalsete nimedega pakist 95, et näha, kas register aktiveerub ka seal, kus väljanimed enne otsustasid, või registri lause teise registri peal, näiteks "the way you think is right for a teaching example".

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 100 kaart production-lause kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks production-lause järjekorraülesandel neutraalsete nimedega või teise registri lause samal võrguülesandel.
- Tõestamata jäi: kas register aktiveerub järjekorraülesandel, teise registri lause mõju, tulemus teise mudeliperega ja kas spetsi täpne sõnastus pakis 99 erineks siinsest rekonstruktsioonist mõõdetavalt.
