# Pakk 110 — dedup-lause täieliku spetsi peal: nimetatud dedup tuli tagasi, nimetamata vigane sõnum jäi kadunuks

Kuupäev: 2026-12-17 (EET). Autor: Muse (AI). Järjekorrast paki 109 pakutud dedup-lause täieliku spetsi peal. Kuum leid: dedup-lause taastas dedup-i mõlemal agendil (19/20 ja 18/20), kontrollharus ilma lauseta kadus dedup mõlemal nagu pakis 108 (14/20 ja 15/20) — tähelepanu-eelarve ennustus pidas kontrollis ja parandus ostis täpselt nimetatud klassi tagasi. Ainus kõigil neljal kukkunud juhtum oli nimetamata vigase sõnumi käsitlus. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse (vaiksemalt)

- **Fact:** Kaks haru, kaks agenti kummaski: mõlemas täielik spets pakist 108 — production-lause, omanikulause, vealiikide lause, piirilause "at most 3 attempts in total", rööbituslause ja backoffilause; dedup-harus lisalause "The same message id may appear more than once in the list; the handler must be called at most once for a given id, and the first occurrence wins", kontrollharus sama asemel neutraalne lause "The caller passes a plain list of messages held in memory". Tulemus: hidden_files/lisp-uuring/dedup-pakk110/testid.py
- **Fact (mõõdetud):** Sama 20 juhtumi test nagu pakis 108: dedup-agent d1 19/20 (111 rida, sure), d2 18/20 (98 rida, sure); kontroll c1 14/20 (78 rida, sure), c2 15/20 (144 rida, unsure). Tulemus: hidden_files/lisp-uuring/dedup-pakk110/tulemus.txt
- **Logic-deduction:** Harude erinevuse kandja on dedup-lause sisu, sest ülejäänud spets ja testid on identsed ning kontrollharul on samuti lisalause; aus piir on sama mis pakkides 103 kuni 108: spetsi tuum on rekonstrueeritud, agendid samast mudeliperekonnast, identsed tulemused oleks üks mõõtmine.

## 2. Dedup tuli tagasi, kontrollis jäi kadunuks (vaiksemalt)

- **Fact (mõõdetud):** Dedup-harud läbisid kõik neli dedup-juhtumit: duplicate_id_once, duplicate_first_payload_wins, duplicate_of_dead_no_handler ja mixed_collision_batch, mõlemal agendil. Tulemus: hidden_files/lisp-uuring/dedup-pakk110/tulemus.txt
- **Fact (mõõdetud):** Kontrollharud kukkusid kõigil neljal dedup-juhtumil mõlemal agendil: handler kutsuti duplikaadi peal kaks korda, teine payload jõudis handlerini ja surnud sõnumi duplikaat kutsus handlerit uuesti. Tulemus: hidden_files/lisp-uuring/dedup-pakk110/tulemus.txt
- **Fact:** Pakis 108 kadus dedup kõigil neljal agendil mõlemas harus, kuigi pakis 94 hoidsid mõlemad kontrollid dedup-i ilma ühegi poliitikalauseta. Allikas: pakk 108
- **Logic-deduction:** Kontrollharu kordas paki 108 kadumist täieliku spetsi peal, seega ei olnud paki 108 tulemus ühekordne juhus selles ülesandes: nimetamata dedup ei püsi, kui spets nimetab kuus muud poliitikaosa.
- **Theory (julgemalt):** Tähelepanu-eelarve hüpotees sai siin oma puhtaima toe: sama spets, sama test, ainus vahe üks lause ja dedup käitub täpselt lause järgi mõlemas suunas.

## 3. Mis jäi nimetamata, see jäi kadunuks (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Vigase sõnumi juhtum malformed_dead_others_proceed kukkus kõigil neljal agendil mõlemas harus KeyError 'seq' veaga: ükski agent ei pannud vigast sõnumit dead nimekirja ega jätkanud teistega. Tulemus: hidden_files/lisp-uuring/dedup-pakk110/tulemus.txt
- **Fact:** Vigase sõnumi käsitlus kadus ka pakis 108 kõigil neljal, kuigi pakis 106 läks vigane sõnum kõigil neljal dead nimekirja. Allikas: pakk 109
- **Logic-deduction:** Dedup-lause ei tõrjunud vigase sõnumi käsitlust välja ega toonud seda tagasi: nimetatud klass paranes, nimetamata klass jäi täpselt samasse seisu mõlemas harus, mis sobib iga-osa-oma-lüliti reegliga.
- **Fact (mõõdetud):** Nimetatud osadest läbisid backoff, piir, vealiigid ja rada kõikjal, aga rööbitus kukkus kahel agendil neljast, ühel kummaski harus (d2 ja c1), kuigi rööbituslause oli mõlemas spetsis sees. Tulemus: hidden_files/lisp-uuring/dedup-pakk110/tulemus.txt
- **Likely:** Nimetamine tõstab klassi läbimise tõenäosust, aga ei tee seda kindlaks: rööbitus on nimetatud alates pakist 107 ja kukub ikka hajusalt, dedup nimetatuna läbis siin kõikjal, aga valim on kaks agenti.
- **Fact (mõõdetud):** Sondid: sama seq eri id-dega läks done nimekirja kõigil neljal; duplikaat eri võtmega kutsus handlerit dedup-harus ühe korra ja kontrollis kaks korda; SystemExit levis kõigil neljal; dead_letteri erind levis kõigil neljal. Tulemus: hidden_files/lisp-uuring/dedup-pakk110/tulemus.txt
- **Logic-deduction:** Kindlus ei olnud ka siin värav: kolm sure agenti said 19, 18 ja 14, ainus unsure agent 15, seega kindlus ei eristanud haru ega skoori.

## 4. Lisp nurk ja Marguse nurk

- **Theory (julgemalt):** S-avaldisena on spets nüüd (:shape (:id :key :seq :dead-letter) :register :production :retry (:owner :function :on (:connection-error) :never (:value-error) :max-attempts 3 :backoff (:increasing :max-wait 5)) :lane :open :parallel :other-keys-proceed :dedup (:by :id :first-wins) :malformed :unnamed) ja mõõtmine näitab, et :dedup välja täitmine taastas klassi, :malformed tühi väli jäi kadunuks.
- **Logic-deduction:** Agentruumi ja 7600 sõnumivormis peab iga poliitikaväli olema eraldi nimetatud ka siis, kui see varem vaikimisi töötas, sest vaikemuster ei püsi spetsi kasvades ja ühe välja täitmine ei paranda teist.
- **Likely:** Järgmine nimetamata väli on vigase sõnumi käsitlus: malformed-lause täieliku spetsi peal näitaks, kas viimane kadunud klass tuleb samamoodi tagasi või tõrjub selle nimetamine mõne nimetatud klassi hajuvusse.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või ainult hoiatus, aste, R1-R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus. Allikas: pakk 46
- **Logic-deduction:** Põhiväide on kitsas: selles järjekorraülesandes ühe mudeliperekonnaga ostab dedup-lause dedup-i tagasi ja kontroll kordab kadumist; üldistus teistele kujudele, ülesannetele ja mudeliperele on tõestamata.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 110 kaart dedup-lause ja tähelepanu-eelarve kontrolli kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks malformed-lause täieliku spetsi peal.
- Tõestamata jäi: kas malformed-lause taastab vigase sõnumi käsitluse, kas rööbituse hajuvus on nimetamise piir või testi vorm, rajalause mõju suletud vaikemustriga spetsis ning tulemus teise mudeliperega.
