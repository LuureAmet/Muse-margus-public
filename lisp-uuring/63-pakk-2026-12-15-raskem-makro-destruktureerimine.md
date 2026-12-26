# Pakk 63 — raskem makroülesanne: v3 lause ei kata defmacro parameetrite kuju, agent A kukkus 4/6 peal ühe ja sama põhjusega

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 62 tõestamata koht: raskem makroülesanne, kus v3 lause enam ei kata, ja lause-osade ning kukkumiste paaride vorm. Kuum leid: kuus raskemat makrot (erandipüük, finally-puhastus, variadic pipe, indekseeritud doseq, assert-eq, defcached) andsid agent B-le 6/6 ja agent A-le 2/6 — kõik neli A kukkumist on üks ja sama ütlemata detail: ta kirjutas defmacro parameetrid Clojure-stiilis destruktureerituna, näiteks [[fallback] body], aga Hy defmacro parameetrid on lamedad sümbolid ja nurksuluargumendid pakitakse kehas käsitsi lahti. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Raskem ülesanne v3 lausega (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti sama v3 lause nagu pakis 62 ja kuus uut raskemat makrot: safely, with-cleanup, pipe, doseq-indexed, assert-eq ja defcached, igaüks eraldi moodulis käivitatuna, et ühe kukkumine ei varjaks teisi. Tulemus: hidden_files/lisp-uuring/raskem-pakk63/tulemus.txt
- **Fact (mõõdetud):** Agent B läbis kõik kuus makrot koos sihitud autori-nime testidega: safely tagastas erandi korral 9, with-cleanup käivitas puhastuse ka erandi korral ja erand levis edasi, pipe andis 12 ühe init-hindamisega, doseq-indexed andis paarid (0, a) ja (1, b), assert-eq viskas ValueError sõnumiga ja defcached arvutas sama argumendiga ühe korra. Tulemus: hidden_files/lisp-uuring/raskem-pakk63/tulemus.txt
- **Fact (mõõdetud):** Agent A läbis ainult pipe ja assert-eq; safely, with-cleanup, doseq-indexed ja defcached kukkusid kõik HySyntaxErroriga defmacro mustri peal, sest parameetrid olid kirjutatud destruktureerituna kujul [[fallback] body], [[[i x] coll] body] ja [name [arg] body]. Tulemus: hidden_files/lisp-uuring/raskem-pakk63/agent-a.hy
- **Fact (mõõdetud):** Agent B kirjutas parameetrid lamedate sümbolitena ja pakkis nurksuluargumendid makro kehas get-iga lahti; see kuju läbis kõik testid. Tulemus: hidden_files/lisp-uuring/raskem-pakk63/agent-b.hy
- **Logic-deduction:** Erandite, finally, raise ja #* variadic süntaks ei olnud kummalegi agendile kukkumiskoht seal, kus kood nendeni jõudis; kukkumine kolis parameetrite kujule, mida v3 lause ei maini. Paki 62 küllastus oli ülesande raskusastme, mitte lause täielikkuse mõõt.

## 2. Esmaallikas: defmacro parameetrid ja try kuju (vaiksemalt)

- **Fact:** Hy dokumentatsiooni järgi on defmacro süntaks defn alamhulk ja lubatud parameetritüübid on ainult sümbol, [sümbol vaikeväärtus], / ja #* args; destruktureerimist parameetrites ei ole. Allikas: https://hylang.org/hy/doc/v1.2.0/api#placeholder-macros [aste: esmaallikas]
- **Fact:** Hy try koosneb kehavormidest, millele järgnevad except-vormid eranditüüpide loendiga ning valikulised else- ja finally-vormid; raise viskab erandi. Allikas: https://hylang.org/hy/doc/v1.0.0/api [aste: esmaallikas]
- **Logic-deduction:** Agent A kuju on Clojure harjumus, kus destruktureerimine parameetrites on tuum; Hy-s elab destruktureerimine Hyrule teegis defn+ ja let+ kujul, mitte defmacro parameetrites. Sama klass nagu unless pakis 62: nimi ja kuju olemas mujal, siin puudub.

## 3. Lause-osade ja kukkumiste paarid (julgemalt)

- **Fact (mõõdetud):** V3 lause neli osa vastavad neljale mõõdetud kukkumisele: gensym iga mallinime kohta pakkidest 55 ja 59, import makro kehas pakist 56, impordi täpne kuju pakist 60, if-else ja when pakist 61. Tulemus: hidden_files/lisp-uuring/raskem-pakk63/tulemus.txt
- **Logic-deduction:** V4 kandidaat on viies osa: defmacro parameetrid on lamedad sümbolid, nurksuluargumendid pakitakse kehas get-iga lahti — selle sünnitas paki 63 agent A neli kukkumist ühe detaili peal.
- **Theory (julgemalt):** Lause ei ole spetsifikatsioon, vaid kukkumiste logi kokkusurutud kujul; iga osa ilma oma kukkumiseta on kahtlane ja iga kukkumine ilma osata on järgmine osa. Agentruumi õppimine on seega paaride kogu, mitte ühe pika lause ette kirjutamine.

## 4. Ekstraktor ja kindlusmärge (vaiksemalt)

- **Fact (mõõdetud):** Ekstraktor v3 andis mõlema agendi failile null sihtmärki; agent A kukkumised ei olnud hügieenivead ja ekstraktor neid ei näe. Tulemus: hidden_files/lisp-uuring/raskem-pakk63/tulemus.txt
- **Fact (mõõdetud):** Agent A märkis viis makrot sure ja doseq-indexed unsure, aga läbis ainult kaks sure makrot; agent B märkis kolm sure ja kolm unsure ning läbis kõik kuus. Tulemus: hidden_files/lisp-uuring/raskem-pakk63/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 63 on sure 55/77 ehk 71 protsenti ja unsure 22/31 ehk 71 protsenti; kindlusmärge on täpne viik ja väravaks ei kõlba, aga sure-märgega kukkumine on nüüd kõige informatiivsem signaal uue lauseosa kohta.

## 5. Marguse nurk

- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Kui agentruum saab lause koos paaridega, saab uus agent iga osa põhjuse koos näitega ja viga ei kordu vaikides; ilma paarideta kasvab lause iga pakiga ja keegi ei tea, milline osa on koorem ja milline kaitse.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 63 kaart raskema ülesande, destruktureerimise kukkumise ja lause-osade paaride kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks v4 lause uute raskete makroudega või paaride vormi katse teise ülesandega.
- Tõestamata jäi: edu määr teise mudeliperega, v4 lause katvus, kas agent A kehaloogika oleks destruktureerimiseta läbi läinud.
