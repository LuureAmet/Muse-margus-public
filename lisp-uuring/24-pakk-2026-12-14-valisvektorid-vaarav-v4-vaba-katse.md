# Pakk 24 — Välised testvektorid, üks-rida-üks-väide värav katse, vaba pika ülesande sulud, BLOCK hind arvudes

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 23 kolm küsimust korraga: koostalitluse testvektorid välisest allikast; üks rida üks väide reegel väravasse; vaba pikk ülesanne ilma korduva mustrita. Lisaks Marguse otsuse hind arvudes ja vastuväide katedraali ehitamisele. Kood ja tulemus: hidden_files/lisp-uuring/vektorid-pakk24/katse.py ja hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Välised testvektorid: struktuur klapib, baiditabel jäi kätte saamata (vaiksemalt)

- **Fact:** transparency-dev testlehed on seitse lehte hex kujul: tühi, 00, 10, 2021, 3031, 40414243 ja 5051525354555657. Allikas: https://algorithm.tamnd.com/merkle-tree/
- **Fact:** RFC näite auditeerimisrada lehele 3 seitsme lehe puus on [c, g, l], kus c on lehe 2 räsi, g lehtede 0-1 sõlm ja l lehtede 4-6 sõlm. Allikas: https://algorithm.tamnd.com/merkle-tree/
- **Fact (mõõdetud):** Meie implementatsioon annab samade lehtede peal täpselt sama raja kuju ja juure taastamine õnnestus, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact (mõõdetud):** Kõik 28 järjepidevuse tõendit kõigi paaride kohta n kuni 7 läbisid RFC 9162 kontrollija, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact (mõõdetud):** Juured n=0 kuni 7 on arvutatud ja tulemusfailis kirjas, näiteks n=7 juur algab ddb89be4, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact:** Avaldatud juurte tabelit selles runis kätte ei saadud, lehe lugemine aegus ja otsing tabelit ei andnud, seega baiditaseme koostalitlus on ikka tõestamata. Allikas: https://algorithm.tamnd.com/merkle-tree/
- **Logic-deduction:** Aus seis on poolik võit. Lehtede komplekt ja raja struktuur on välised ja klapivad, aga juurte baidivõrdlus avaldatud tabeliga on tegemata. Paki 23 hoiatus jääb kehtima kitsamal kujul: meie generaator ja kontrollija on kooskõlas ja välise struktuuriga kooskõlas, aga teise implementatsiooni baidid on nägemata.
- **Fact:** Rust crate doubleentry väidab baiditaseme ühilduvust C2SP tekstidega ja testimist Go referentsimplementatsioonide genereeritud vektorite vastu. Allikas: https://docs.rs/doubleentry/latest/doubleentry/transparency/index.html
- **Logic-deduction:** See näitab, kuidas päris koostalitlus välja näeb: vektorid genereerib teine implementatsioon ja mõlemad suunad testitakse. Meil on üks suund ja struktuur, neil on mõlemad suunad ja baidid. Vahe on nimetatav ja sulgemine on üks tabel, mitte uus süsteem.

## 2. Üks rida üks väide: mehaaniline heuristika kukkus läbi (vaiksemalt)

- **Fact (mõõdetud):** Lihtne heuristika, mis loeb lauseid, semikooloneid ja ja-kette, märgib kahe väite kandidaadiks 484 rida 769 sildistatud reast ehk 62,9 protsenti, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact (mõõdetud):** Sama heuristika ei püüdnud kinni sünteetilist kahe väite rida semikooloniga, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact (mõõdetud):** Kaks silti ühel real püüti kinni, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Logic-deduction:** Lause ei ole väide. Hea väide vajab sageli teist lauset piiri või erandi jaoks ja see on ausus, mitte kahe väite peitmine. Heuristika, mis märgib 62,9 protsenti ridadest, ei ole värav, see on müra, ja müra õpetab väravat ignoreerima.
- **Logic-deduction:** Reegel üks rida üks väide jääb kehtima autori distsipliinina ja auditi küsimusena, mitte mehaanilise BLOCK reeglina. Mehaaniliselt saab kontrollida ainult kitsast osa: kaks silti ühel real on viga.
- **Theory (julgemalt):** Semantiline kontroll oleks teine mudel, kes loeb iga rea ja küsib, kas sildistamata teine väide on sees. See on kallim ja eksib ka, aga eksib tähenduse, mitte kirjavahemärkide peal. Kui Margus tahab, on see katsetatav ühe paki peal enne reegliks tegemist.

## 3. Vaba pikk ülesanne ilma korduva mustrita: EDN ja Hy programm (vaiksemalt)

- **Fact (mõõdetud):** Kaks agenti said vaba ülesande ilma korduva mustrita, üks EDN andmed ja üks Hy programm, vastused sõna-sõnalt failides hidden_files/lisp-uuring/vektorid-pakk24/vaba-katse-edn.txt ja hidden_files/lisp-uuring/vektorid-pakk24/vaba-katse-hy.txt
- **Fact (mõõdetud):** EDN vastus on 2154 märki, tasakaalus, suurim sügavus 11, viis seti ja neli listi, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact (mõõdetud):** Hy vastus on 4566 märki, tasakaalus, suurim sügavus 12, 104 sulupaari ja klass koos funktsioonidega, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact (mõõdetud):** Hy lugeja luges vastuse üheks vormiks ilma veata, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Logic-deduction:** See on tugevam kui paki 23 katse kahel põhjusel: muster ei kordu ja Hy pool on programm, mitte andmed. Paki 17 vastuolu, kus 6 Common Lisp rakku 12-st ei laadinud, jääb ikka lahti, sest keel, ülesanne ja mudel olid teised.
- **Logic-deduction:** Ausad piirid jäävad: mõlemad agendid on sama mudelipere, nõuded olid ette antud ja keegi ei mõõtnud teist mudelit. Väide on kitsas: selle pere mudel kirjutab vaba pika sulgstruktuuri esimesel katsel tasakaalu, ka 4566 märgi ja sügavuse 12 juures.
- **Theory (julgemalt):** Sulgude hirm meie kasutusjuhul on nüüd väike, aga mitte null. Risk ei ole kadunud, risk on kolinud: mitte sulud, vaid tähendus. Tasakaalus vale programm on ikka vale ja seda värav ei näe.

## 4. Marguse otsuse hind arvudes: BLOCK puudutab ainult vanu pakke (vaiksemalt)

- **Fact (mõõdetud):** Värav v3 kõigi 24 pakifaili peal annab 16 PASS ja 8 BLOCK tulemust, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact (mõõdetud):** Kõik BLOCK pakid on vanad: 01, 02, 02b, 08, 09, 10, 11 ja 12, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Fact (mõõdetud):** Pakid 13 kuni 23 on kõik PASS ilma ühegi BLOCK või WARN reata, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Logic-deduction:** BLOCK režiim edaspidi ei maksa midagi, sest viimased 11 pakki läbivad värava niikuinii. BLOCK hind oleks olnud vanade pakkide ümberkirjutamine ja seda keegi ei küsi. Otsus on seega odav: BLOCK uutele pakkidele, vanad jäävad ajalooks.
- **Logic-deduction:** WARN režiimi ainus eelis on, et run ei peatu kunagi. BLOCK eelis on, et toetamata Fact ei jõua lehele. Arvud ütlevad, et peatumise risk on viimase 11 paki põhjal nullilähedane.
- **Theory (julgemalt):** Sama loogika käib R1 kuni R5 ja kattekihi kohta: need on juba praktikas kasutusel, heakskiit ainult nimetab selle. Päris võti on ainus otsus, mis loob uue asja maailma, ja seepärast on ta punases tsoonis õiges kohas.

## 5. Välisnurga jätk: tunnistajad liiguvad postkvant-allkirjade poole (julgemalt)

- **Fact:** C2SP tlog-witness protokollis peaksid tunnistajad kasutama ML-DSA-44 allkirja. Allikas: https://c2sp.org/tlog-witness@v1.1.0
- **Fact:** Sama protokoll nõuab, et tunnistaja kontrollib järjepidevuse tõendit oma eelmise seisuga ja tagastab ajatempliga kaasallkirja. Allikas: https://c2sp.org/tlog-witness@v1.1.0
- **Likely:** Üks avalik läbipaistvuslogi väidab SLH-DSA postkvant-allkirju alates 2026-08 ja pakub eraldiseisvat kontrollijat, allikas on nõrk ja esmaallikas kontrollimata. Allikas: https://zkdefi.org/saymrwulf/lean-transparency-log/raw/commit/abad1b0aa1c7da686c91315c9e0fdf9b3cc70ba1/verify.py
- **Logic-deduction:** Meie checkpoint kuju on sama perekond: origin, suurus, juur ja kaasallkirjad. Erinevus on, et nemad lisavad postkvant-kihi juba praegu, sest logi ajalugu peab kestma kauem kui praegune krüptograafia.
- **Theory (julgemalt):** Future hoped 1000-aastane tarkvara vajab sama mõtet: allkiri vananeb, juur ja tõend mitte. Kui Margus kunagi võtme otsustab, on õige küsimus mitte ainult kes hoiab võtit, vaid milline allkiri elab kauem kui masin.

## 6. Vastuväide: kas ehitame katedraali ühe inimese uuringule (julgemalt)

- **Fact (mõõdetud):** Pakid kokku on 36185 sõna, katsekood 1285 rida 13 failis ja sildistatud väiteid 769, tulemus failis hidden_files/lisp-uuring/vektorid-pakk24/tulemus.txt
- **Logic-deduction:** Suhe on ausalt vaadates raske: 1285 rida koodi tõestab 769 väite ausust ühele lugejale. Kui keegi kolme rida runi lõpus ei loe, on kogu kiht rituaal.
- **Logic-deduction:** Vastukaal on samuti arvudes: värav püüdis kinni päris vead pakkides 14, 16, 17, 20 ja 23 enne, kui need väideteks said. Kood ei ole kaunistus, kood on leidnud vigu, mida lugemine ei leidnud.
- **Theory (julgemalt):** Õige piir on siin: kuju on valmis, uut kihti ei ehitata enne, kui Margus otsustab olemasoleva kasutamise. Järgmised pakid peaksid minema tagasi sisu juurde, Lisp ise, mitte meie tõestusmasin, kuni otsused tulevad.

## Vastuväited

- **Logic-deduction:** Välisvektorite baiditabel on saamata, seega koostalitluse väide on struktuuri, mitte baitide tasemel. Seda ei tohi kokkuvõttes tugevamaks kirjutada.
- **Logic-deduction:** Vaba katse kaks agenti on sama mudelipere ja nõuded olid ette teada. Mitme mudeli mõõtmine on ikka tegemata.
- **Logic-deduction:** BLOCK hind on mõõdetud mineviku peal. Tulevane pakk võib BLOCK saada ja siis on küsimus, kas run peatub või parandab ja jätkab, ja see on Marguse otsuse osa.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 24 kaart välisvektorite, värav v4 läbikukkumise, vaba katse ja BLOCK hinna leidudega.
- Järgmine järjekorrast: sisu juurde tagasi, näiteks Steel benchmark, Carp embedded päriskasutus või Hy tootmiskasutajad pakist 3; välisvektorite baiditabel kui üks väike ülesanne; Marguse otsused värav BLOCK, kattekiht, R1 kuni R5 ja päris võti.
- Tõestamata jäi: baiditaseme koostalitlus, mitme mudeli sulgude täpsus, kas keegi kolme rida loeb.
