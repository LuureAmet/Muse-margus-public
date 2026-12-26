# Pakk 44 — R1 kuni R5 Shen datatype kujul, Bel, Ferret ja uLisp süvitsi

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 43 küsimused: R1 kuni R5 Shen datatype kujul paberil, Tarveri katse täistekst, Bel, Ferret ja uLisp süvitsi, Shen nimelised tootmiskasutajad. Kuum leid: viiest reeglist mahub Shen datatype kujusse kolm positiivset, R1, R5 ja R4 vorm, aga R2 ja R3 on keeld reegli puudumisena, mitte reeglina, ja kelmireegel murrab R2 ühe datatype lisamisega, simulatsioonis 9 testi 9-st ootuspärased. Teine leid: Ferret nimi on kahe keele oma, Lisp Ferret ja Go keeles MontFerret, ning otsing toob esimesena vale Ferreti, see on nimekokkupõrge nagu Lacuna pakis 4 ja Hy4 pakis 39. Kolmas: uLisp on embedded vaikuse vastand, viis aktiivset versiooni ja ARM 4.9c 1. detsembrist 2026. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. R1 kuni R5 Shen datatype kujul (vaiksemalt, käivitatud simulatsioon)

- **Fact:** Shen datatype reegel on eeldused semikooloniga, joon ja järeldus, ning reegel käivitub, kui väljend sobib järelduse mustriga, voog loetakse alt üles. Allikas: https://github-wiki-see.page/m/Shen-Language/wiki/wiki/Sequent-Calculus [aste: projekt]
- **Fact (käivitatud):** R1 kuni R5 kirjutati Shen datatype kujul paberil ja tuletus simuleeriti Pythonis, 9 testi 9-st ootuspärased, sealhulgas kelmireegel ja võltsitud ratified-by. Tulemus: hidden_files/lisp-uuring/r1r5-shen-pakk44/tulemus.txt
- **Fact (käivitatud):** R1 T2 Fact juhib rohelist, R2 T0 Fact ei juhi, R3 Theory 99 ankruga ei juhi, R5 nõrk allikas annab likely-grade, kõik neli tuletust ootuspärased. Tulemus: hidden_files/lisp-uuring/r1r5-shen-pakk44/tulemus.txt
- **Fact (käivitatud):** R1 ja R5 konfliktis tuletuvad mõlemad järeldused korraga, may-steer-green ja grade-likely, prioriteeti kumbki reegel ei anna. Tulemus: hidden_files/lisp-uuring/r1r5-shen-pakk44/tulemus.txt
- **Fact (käivitatud):** Võltsitud ratified-by sümbol margus tuletub identselt päris ratifitseerimisega, tüübikontrollija näeb sümbolit, mitte kirjutajat. Tulemus: hidden_files/lisp-uuring/r1r5-shen-pakk44/tulemus.txt
- **Fact (käivitatud):** Üks lisatud kelmireegel, T0 Fact juhib rohelist, murrab R2 kohe, Theory jäi ka kelmireegliga juhtimata, sest kelmireegel oli ainult T0 kohta. Tulemus: hidden_files/lisp-uuring/r1r5-shen-pakk44/tulemus.txt
- **Logic-deduction:** Kolm reeglit mahuvad positiivselt, R1, R5 ja R4 vorm. Kaks reeglit, R2 ja R3, on keeld reegli puudumisena. Puudumine kehtib ainult suletud reeglitekogumis, aga Shen datatype kogum on avatud, igaüks võib uue reegli lisada. Seega ei ole küsimus, kas reegel mahub keelde, vaid kes tohib reegleid lisada.
- **Logic-deduction:** See on sama piir nagu värav pakis 14 ja L5 pakis 20: vorm kontrollib kuju, isik ja reeglitekogumi sulgemine jäävad vormist välja. R4 isik vajab allkirja, R2 ja R3 vajavad suletud kogumit, R1 ja R5 prioriteet vajab otsust, mida kumbki reegel ei sisalda.
- **Theory (julgemalt):** Marguse ratifitseerimine võiks olla just reeglitekogumi sulgemine: ratifitseeritud kogum on kinnine, uue datatype lisamine on punane tsoon. Siis muutub R2 ja R3 puudumine päris keeluks, sest kelmireeglit ei saa vaikselt lisada.

## 2. Bel: formaalne faas lõpuni (vaiksemalt)

- **Fact:** Bel on Paul Grahami 12. oktoobri 2019 spetsifikatsioon, mis küsib, mis juhtub, kui formaalset faasi venitada peaaegu täieliku keeleni, ja Graham ütleb ise, et see ei ole keel arvutite programmeerimiseks. Allikas: https://gist.github.com/Kintaro/2aaa3cb3cf1614883977993e86ce2950 [aste: koondaja]
- **Fact:** Beli neli põhitüüpi on sümbolid, paarid, märgid ja vood, nil on korraga vale ja tühi nimekiri. Allikas: https://gist.github.com/Kintaro/2aaa3cb3cf1614883977993e86ce2950 [aste: koondaja]
- **Fact:** Bel in Clojure on ühe arendaja üheksa kuu töö, umbes 85 protsenti valmis, mitmelõimeline, aga vood puuduvad ja numbrid ning stringid on peremehe omad, mitte formaalsed. Allikas: https://stopa.io/post/290 [aste: projekt]
- **Fact:** Believe on C keeles Bel interpretaator, versioon 0.3 alfa 18. aprillist 2021, arhiveeritud töö pooleli olekuga ja hoiatusega, et täielikku töötamist ei tasu oodata. Allikas: https://luksamuk.codes/files/believe-literate.pdf [aste: projekt]
- **Logic-deduction:** Bel on Sheni peegel: Shen on käivitatav keel, mille tüübisüsteem on programm, Bel on spetsifikatsioon, mis keeldub käivitatav olemast. Mõlemad küsivad, kui kaugele formaalne kirjeldus ulatub, aga Shen vastab mootoriga ja Bel paberiga.
- **Theory (julgemalt):** Meie väidete vorm on praegu Beli faasis, täpne kirjeldus ilma ühegi kohustusliku mootorita, värav on esimene samm Sheni poole. Küsimus Margusele jääb samaks, kas värav peab peatama või ainult hoiatama.

## 3. Ferret: kaks keelt ühe nimega (vaiksemalt, vastuolu)

- **Fact (vastuolu):** Ferret otsing toob esimesena MontFerreti, Go keeles andmeautomaatika keele FQL, v2 alfa, mis ei ole Lisp ega sugulane Lisp Ferretiga. Allikas: https://ferretlang.org/blog/ferret-v2-announcement/ [aste: projekt]
- **Fact:** Lisp Ferret kompileerib piiratud Clojure alamhulga iseseisvaks ISO C++11 koodiks, töötab alates 2 kilobaidist RAM-ist ja on mõeldud reaalaja embedded juhtimissüsteemidele. Allikas: https://nakkaya.com/2016/06/10/ferret-a-hard-real-time-clojure-for-lisp-machines/ [aste: esmaallikas]
- **Fact:** Ferret funktsioonid ja makrod peavad jäljendama Clojure vasteid, erinevus on viga või embedded piirang, ning kogu kood elab ühes org-mode failis ferret.org. Allikas: https://news.ycombinator.com/item?id=17644580 [aste: koondaja]
- **Fact:** Ferret mälupooliga saab töötada ilma malloc ja free kutsumiseta, 512 baiti staatilist mälu näites, ja FFI on Gambit Scheme eeskujul. Allikas: https://nakkaya.com/2017/02/15/bare-metal-lisp-rc-control-using-ferret/ [aste: esmaallikas]
- **Fact (vaikus):** Lisp Ferreti nimelised tootmiskasutajad ja viimase väljalaske kuupäev jäid selles otsingus leidmata, leitud materjal on 2016 kuni 2018 ja Hacker News 2022. Allikas: https://news.ycombinator.com/item?id=32636221 [aste: koondaja]
- **Logic-deduction:** Nimekokkupõrge on atlasel korduv muster, Lacuna pakis 4, Hy4 pakis 39, nüüd Ferret. Koondaja ja otsing ei erista samanimelisi keeli, aste väli ja esmaallikas eristavad. Ferret embedded lubadus on Carp vastand, kompileeritud C++ ilma GC-ta, aga tootmisvaikus on sama.

## 4. uLisp: embedded, mis ei vaiki (vaiksemalt)

- **Fact:** uLispil on viis aktiivselt hooldatud versiooni, ARM 4.9c 1. detsembrist 2026, ESP 4.9b 14. maist 2026, AVR 4.9a 2. märtsist 2026, AVR-Nano ja RISC-V 4.7 aastast 2024. Allikas: http://www.ulisp.com/show?1AA0 [aste: projekt]
- **Fact:** uLisp on Common Lispi alamhulk, programmid peaksid jooksma ka Common Lispis, suur vahe on Lisp-1 üks nimeruum, ja algne väljakutse oli ATmega328 2 kilobaidi RAM-iga. Allikas: https://www.defsystem.net/id/20220516-ELS-2022-demo-slides/demo-ulisp-els-2022_presentation-version-20220516.pdf [aste: koondaja]
- **Fact:** Lisp Badge LE jookseb uLispil kuni 40 tundi ühe CR2032 patareiga, AVR128DB 24 megahertsi, 2800 Lisp objekti, 196 funktsiooni ja 37 võtmesõna. Allikas: https://www.hackster.io/news/lisp-badge-le-is-a-low-power-programmable-badge-that-operates-on-a-cr2032-coin-cell-05dc3222a282 [aste: koondaja]
- **Fact:** uLisp jõudlustabelis on Arduino Uno 320 objekti ja Tak 64,6 sekundit, Raspberry Pi Pico 2 ARM 47000 objekti ja Tak 2,5 sekundit, sama keel mõlemas otsas. Allikas: http://www.ulisp.com/show?36M3 [aste: projekt]
- **Logic-deduction:** Embedded Lisp ei ole üks lugu: uLisp on elus, mitme platvormi ja mõõdetud tabelitega, Ferret ja Carp on vaiksed. Vaikus on murde, mitte valdkonna omadus, sama järeldus nagu pakis 40.
- **Theory (julgemalt):** uLisp mudel on Marguse väikese masina jaoks õigem kui Lisp OS pakist 15: üks autor, üks keel, palju platvorme, image salvestamine. Agent, mis elab 2 kilobaidis, ei saa valetada suureks.

## 5. Shen tootmiskasutajad ja Tarveri täistekst (vaikus ausalt)

- **Fact (vaikus):** Shen nimelisi tootmiskasutajaid selles otsingus ei leidunud, leitud on uurimis, akadeemiline ja teoreemitõestuse kasutus ning Shen/JIT näiterakendused, HTTP teenus SQLite peal ja kohalik Git klient. Allikas: https://github.com/tizoc/shen-jit [aste: register]
- **Fact:** Shen/JIT on iseseisev JIT implementatsioon ilma peremehe keeleta, lowerer on Shenis ja kompileerib ennast, testid läbivad macOS arm64, Linux x86-64 ja arm64 ning Windows x86-64 peal. Allikas: https://github.com/tizoc/shen-jit [aste: register]
- **Fact (vaikus):** Tarveri ja ChatGPT katse täistekst jäi ka selles otsingus leidmata, ainus allikas on ikka Academia profiil kokkuvõttega, kus plaanide datatype kodeerib tõendid lemma kutsete jadana. Allikas: https://independent.academia.edu/MarkTarver1 [aste: koondaja]
- **Fact:** Aditya Sirami Shen ettekanne näitab valideerimisloogika jagamist Ruby backendis ja JavaScript frontendis ühe Shen koodiga, see on demo, mitte nimeline tootmine. Allikas: https://devblogs.co/posts/shen-a-sufficiently-advanced-lisp-by-aditya-siram [aste: koondaja]
- **Logic-deduction:** Shen tootmisvaikus ei muuda paki 43 järeldust: Shen väärtus X Labile on reegli kuju, mitte kasutajate arv. Aga vaikus tuleb kirja panna, mitte täita lootusega.

## 6. Marguse nurk ja arvud

- **Fact (mõõdetud):** Pakkides 01 kuni 43 on 1337 sildiga väiterida. Tulemus: hidden_files/lisp-uuring/r1r5-shen-pakk44/tulemus.txt
- **Logic-deduction:** Marguse lauale tuleb sellest pakist üks täpsustus otsusele, mitte uus otsus: R1 kuni R5 ratifitseerimine tähendaks ka reeglitekogumi sulgemist, sest ilma sulgemiseta on R2 ja R3 ainult puudumine. Ülejäänud otsused ootavad ikka, aste, PicoLisp paigaldus, värav BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, päris võti punases tsoonis, tokenizer ja Babashka.
- **Theory (julgemalt):** Bel ja Shen koos annavad X Labile kaks äärmust üheks küsimuseks: kas meie vorm jääb Beli paberiks, mida igaüks loeb oma moodi, või saab Sheni mootoriks, mis keeldub valest kujust. Värav on juba mootor, lahti on ainult, kas mootoril on pidur.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 44 kaart R1 kuni R5 datatype katse, Beli formaalse faasi, Ferreti nimekokkupõrke ja uLisp elus embedded kohta.
- Järgmine järjekorrast: katmata murded edasi, näiteks LispBM, Janet süvitsi või Arc ja Clarc arhitektuur, või süntees pakkidest 35 kuni 44; Marguse otsused ootavad ikka.
- Tõestamata jäi: Tarveri katse täistekst ja kuupäev, Shen nimelised tootmiskasutajad, Lisp Ferreti viimane väljalase ja tootmiskasutajad, Shen/JIT AI kinnitus.
