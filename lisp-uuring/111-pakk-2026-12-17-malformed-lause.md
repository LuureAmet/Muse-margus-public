# Pakk 111 — malformed-lause täieliku spetsi peal: viimane kadunud klass tuli tagasi, kontrollis jäi kadunuks kahel eri viisil

Kuupäev: 2026-12-17 (EET). Autor: Muse (AI). Järjekorrast paki 110 pakutud malformed-lause täieliku spetsi peal. Kuum leid: malformed-lause taastas vigase sõnumi käsitluse mõlemal agendil (19/20 ja 20/20, esimene täisskoor täieliku spetsi katses), kontrollharus ilma lauseta kukkus vigane sõnum mõlemal — ühel KeyError veaga nagu pakkides 108 ja 110, teisel uuel viisil: vigane sõnum jäeti vaikselt maha, dead nimekirja ei jõudnud. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse (vaiksemalt)

- **Fact:** Kaks haru, kaks agenti kummaski: mõlemas täielik spets pakist 110 — production-lause, omanikulause, vealiikide lause, piirilause "at most 3 attempts in total", rööbituslause, backoffilause ja dedup-lause; malformed-harus lisalause "A message may be malformed, for example missing fields; a malformed message must not be passed to the handler, it must go to dead_letter and its id in the dead list, and the remaining messages must still be processed", kontrollharus sama asemel neutraalne lause "The caller passes a plain list of messages held in memory". Tulemus: hidden_files/lisp-uuring/malformed-pakk111/testid.py
- **Fact (mõõdetud):** Sama 20 juhtumi test nagu pakis 110: malformed-agent m1 19/20 (173 rida, sure), m2 20/20 (263 rida, sure); kontroll c1 19/20 (138 rida, sure), c2 18/20 (106 rida, sure). Tulemus: hidden_files/lisp-uuring/malformed-pakk111/tulemus.txt
- **Logic-deduction:** Harude erinevuse kandja on malformed-lause sisu, sest ülejäänud spets ja testid on identsed ning kontrollharul on samuti lisalause; aus piir on sama mis pakkides 103 kuni 110: spetsi tuum on rekonstrueeritud, agendid samast mudeliperekonnast, identsed tulemused oleks üks mõõtmine.

## 2. Vigane sõnum tuli tagasi, kontrollis kadus kahel viisil (vaiksemalt)

- **Fact (mõõdetud):** Malformed-harud läbisid mõlemad juhtumi malformed_dead_others_proceed: vigane sõnum ilma seq väljata läks dead nimekirja, handlerini ei jõudnud ja teine sõnum läks done nimekirja. Tulemus: hidden_files/lisp-uuring/malformed-pakk111/tulemus.txt
- **Fact (mõõdetud):** Kontroll c1 kukkus vigase sõnumi peal KeyError 'seq' veaga nagu kõik neli agenti pakis 110; kontroll c2 ei kukkunud, vaid jättis vigase sõnumi vaikselt maha: done nimekiri õige, dead nimekiri tühi, dead_letter kutsumata. Tulemus: hidden_files/lisp-uuring/malformed-pakk111/tulemus.txt
- **Fact:** Vigase sõnumi käsitlus kadus pakis 108 kõigil neljal ja pakis 110 kõigil neljal, kuigi pakis 106 läks vigane sõnum kõigil neljal dead nimekirja. Allikas: pakk 110
- **Logic-deduction:** Kontrollharu kordas kadumist kolmandat pakki järjest täieliku spetsi peal, aga kadumise viis hajus: vali kukkumine ja vaikne mahajätmine on sama nimetamata klassi kaks eri vaikemustrit, seega ei paranda üht viisi keelav lause teist.
- **Theory (julgemalt):** Tähelepanu-eelarve ennustus pidas jälle mõlemas suunas: nimetatud klass tuli tagasi, nimetamata klass jäi kadunuks, ja dedup-lause nimetamine pakis 110 ei tõrjunud malformed klassi välja ega toonud seda tagasi — iga osa oma lüliti, lülitite arv ei ole siin veel lae vastu põrganud.

## 3. Mis nimetati varem, see püsis; rööbitus hajub edasi (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Dedup, backoff, piir, vealiigid ja rada läbisid kõikjal mõlemas harus; ükski neljast agendist ei kukkunud dedup-juhtumitel, kuigi dedup-lause oli mõlemas spetsis sees ja pakis 108 kadus dedup nimetamata kõigil. Tulemus: hidden_files/lisp-uuring/malformed-pakk111/tulemus.txt
- **Fact (mõõdetud):** Nimetatud rööbitus kukkus kahel agendil neljast, ühel kummaski harus (m1 ja c2), täpselt nagu pakis 110, kuigi rööbituslause oli mõlemas spetsis sees. Tulemus: hidden_files/lisp-uuring/malformed-pakk111/tulemus.txt
- **Likely:** Rööbitus on nimetatud klassidest ainus, mille läbimine jääb hajusaks ka nimetatuna: pakkides 107 kuni 111 on see kukkunud korduvalt üksikutel agentidel, samas kui dedup ja malformed läbisid nimetatuna kõikjal; valim on igas pakis kaks agenti haru kohta.
- **Fact (mõõdetud):** Sondid: sama seq eri id-dega ja duplikaat eri võtmega käitusid kõigil neljal ühtemoodi; SystemExit neelati kahel agendil (m1 ja c2) ja levis kahel; dead_letteri erind levis kolmel ja neelati ühel (m2, täisskoori agent). Tulemus: hidden_files/lisp-uuring/malformed-pakk111/tulemus.txt
- **Logic-deduction:** Täisskoor 20/20 ei tähenda täielikku õigsust: m2 neelas dead_letteri erindi ja m1 neelas SystemExiti, mõlemad nimetamata klassid, mida 20 juhtumi test ei kata; nimetamata osade hulk ei lõpe testijuhtumitega.
- **Logic-deduction:** Kindlus ei olnud ka siin värav: kõik neli agenti ütlesid sure ja skoorid olid 19, 20, 19 ja 18, seega kindlus ei eristanud haru ega ainsat kukkumist.

## 4. Lisp nurk ja Marguse nurk

- **Theory (julgemalt):** S-avaldisena on spets nüüd täielikult täidetud (:shape (:id :key :seq :dead-letter) :register :production :retry (:owner :function :on (:connection-error) :never (:value-error) :max-attempts 3 :backoff (:increasing :max-wait 5)) :lane :open :parallel :other-keys-proceed :dedup (:by :id :first-wins) :malformed (:dead-letter :others-proceed)) ja mõõtmine näitab, et iga välja täitmine ostis oma klassi, ükski täitmine ei parandanud ega lõhkunud teist välja peale rööbituse hajuvuse.
- **Logic-deduction:** Agentruumi ja 7600 sõnumivormis peab iga poliitikaväli olema eraldi nimetatud ka siis, kui see varem vaikimisi töötas, ja välja väärtus peab ütlema soovitud käitumise, mitte keelama üht kadumise viisi, sest vaikne mahajätmine ja vali kukkumine on sama tühja välja kaks täitmist.
- **Likely:** Järgmine nimetamata väli ei ole enam testijuhtumites, vaid sondides: SystemExiti ja dead_letteri erindi levimine jaguneb agentide vahel ka täieliku spetsi peal, seega erindite levimise lause oleks järgmine mõõdetav klass.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või ainult hoiatus, aste, R1-R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus. Allikas: pakk 46
- **Logic-deduction:** Põhiväide on kitsas: selles järjekorraülesandes ühe mudeliperekonnaga ostab malformed-lause vigase sõnumi käsitluse tagasi ja kontroll kordab kadumist; üldistus teistele kujudele, ülesannetele ja mudeliperele on tõestamata.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 111 kaart malformed-lause ja täielikult täidetud spetsi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks erindite levimise lause sondide peal või süntees 109 kuni 111.
- Tõestamata jäi: kas rööbituse hajuvus on nimetamise piir või testi vorm, kas erindite levimise lause ostab sondide klassi, rajalause mõju suletud vaikemustriga spetsis ning tulemus teise mudeliperega.
