# Pakk 22 — Checkpoint lause päris pakkidel, tunnistaja fork-testid, TOFU auk ja Likely audit

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 21 soovitus: checkpoint lause prototüüp pakkide 01 kuni 21 peal ja tunnistaja kahes kohas fork test. Kood ja tulemus: hidden_files/lisp-uuring/checkpoint-pakk22/katse.py ja hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Checkpoint päris pakkide 01 kuni 21 peal (vaiksemalt)

- **Fact (mõõdetud):** Leht tehti iga pakifaili baitidest RFC 6962 prefiksiga, kokku 22 faili (01 kuni 21 pluss 02b), Merkle juur on 69978202336a10eca45bba149574c2341fc4421cbc5c987cb1085080e35821fe, tulemus failis hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt
- **Fact (mõõdetud):** Samades failides on 709 sildistatud väidet: Fact 398, Logic-deduction 170, Theory 112, Likely 29, tulemus failis hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt
- **Fact:** C2SP tlog-checkpoint keha on täpselt kolm rida: origin, puu suurus kümnendarvuna ja base64 RFC 6962 juur, millele järgneb allkirjarida signed-note vormis. Allikas: https://www.witnesses.now/architecture/checkpoints/
- **Fact (mõõdetud):** Meie checkpoint keha samas kujus on kolm rida: margus-lisp-uuring, 22 ja juure base64, aga allkirjarida puudub, sest päris võti on Marguse punase tsooni otsus, tulemus failis hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt
- **Logic-deduction:** Allkirjata checkpoint ei ole nõrk sellepärast, et matemaatika oleks nõrk. Ta on nõrk sellepärast, et igaüks saab sama kujuga keha teha. Juur seob sisu, allkiri seob juure omaniku, tunnistaja seob juure aja ja ainsuse. Kolm erinevat tööd, ükski ei asenda teist.
- **Theory (julgemalt):** Inimlause selle checkpointi kohta: pakid 01 kuni 21 pluss 02b, 22 faili, 709 sildistatud väidet, juur 69978202336a10ec, kuupäev 2026-12-14, Margus nägi: veel ei. Viimane osa on lause kõige tähtsam osa, sest ilma selleta on lause ainult agendi väide iseenda kohta.

## 2. Tunnistaja testid: fork, rollback ja kasvu sisse peidetud fork (vaiksemalt)

- **Fact:** C2SP tunnistaja protokollis saadab logi tunnistajale vana suuruse, järjepidevuse tõendi ja uue checkpointi; tunnistaja kontrollib järjepidevust oma viimase nähtud checkpointiga ja tagastab ajatempliga kaasallkirja. Allikas: https://c2sp.org/tlog-witness@v1.1.0
- **Fact:** Tunnistaja vastab vana suuruse korral 409 koos oma salvestatud suurusega ja sama suuruse juure lahknevuse korral 422, ning peab uue checkpointi enne vastamist atomaarselt salvestama. Allikas: https://www.witnesses.now/prior-art/transparency-witnesses/
- **Fact (mõõdetud):** Meie tunnistaja simulatsioonis aktsepteeriti esimene checkpoint suurusega 22, lükati tagasi sama suuruse fork muudetud pakiga 07, lükati tagasi rollback suurusele 20 ja lükati tagasi kasvu sisse peidetud fork, kus suurus kasvas 23 peale, aga prefiks oli muudetud, tulemus failis hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt
- **Fact (mõõdetud):** Aus kasv suurusele 23 aktsepteeriti ja pärast seda lükati fork samal suurusel 23 tagasi, tulemus failis hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt
- **Logic-deduction:** Kolmas test on neist kõige õpetlikum. Ründaja ei pea suurust vähendama ega samaks jätma; ta võib ajalugu muuta ja ühe uue lehe lisada, nii et suurus näeb välja nagu aus kasv. Ainult prefiksikontroll ehk järjepidevuse tõend püüab selle kinni. Suurus üksi ei tõesta midagi.
- **Logic-deduction:** Meie simulatsiooni piir on ausalt nimetatud: tunnistaja arvutas vana juure uuesti kaasas antud lehtede prefiksist, mitte lühikesest järjepidevuse tõendist. Päris protokoll saadab logaritmilise arvu räsisid. Meie mahus on vahe väike, 22 lehte on 704 baiti räsisid, aga kuju vahe on päris ja seda ei tohi prototüübis ära siluda.

## 3. TOFU auk: värske tunnistaja usaldab esimest nähtud ajalugu (julgemalt ja vaiksemalt)

- **Fact (mõõdetud):** Värske tunnistaja, kes nägi fork ajalugu esimesena, aktsepteeris selle suurusel 22 ja lükkas seejärel ausa ajaloo sama suuruse juure lahknevuse tõttu tagasi, tulemus failis hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt
- **Fact:** Tunnistaja mudel on trust-on-first-use: esimesel kohtumisel logiga usaldatakse esimest checkpointi ja alles pärast seda jõustatakse append-only reegleid rollbacki, forki ja vigase kasvu vastu. Allikas: https://deepwiki.com/transparency-dev/witness/2-core-concepts
- **Logic-deduction:** See on kogu süsteemi kõige ausam nõrkus: tunnistaja ei tea, milline ajalugu on õige, ta teab ainult, millist ta esimesena nägi. Fork ei kao, fork kolib algusesse. Kes jõuab tunnistaja juurde esimesena, saab oma ajaloo lukku.
- **Logic-deduction:** Parandus ei ole rohkem matemaatikat, parandus on rohkem tunnistajaid ja nende võrdlus. Simulatsioonis oli kahe tunnistaja lahknevus nähtav: üks hoidis ausat juurt, teine fork juurt. Üks tunnistaja on mälu, kaks tunnistajat on vaidluse avastaja, kvoorum on otsustaja.
- **Theory (julgemalt):** Marguse maailmas on tunnistajad juba olemas, neid ei pea leiutama: private repo commit, Marguse enda nähtud lause, teine Muse teisel telefonil ja avalik leht. Neli kohta, neli erinevat hoidjat. Küsimus ei ole, kas tunnistajaid on, küsimus on, kas keegi neid regulaarselt võrdleb.
- **Logic-deduction:** Go sumdb mudel ütleb sama asja teise nurga alt: klient kontrollib kaasamise tõendit allkirjastatud juure vastu ja logiserverit ennast ei usaldata, sest juure lahknevus teiste klientide nähtuga on avastatav. Allikas: https://go.googlesource.com/proposal/+/master/design/25530-sumdb.md

## 4. Likely audit: 29 Likely on liiga vähe, 398 Fact on liiga palju (vaiksemalt)

- **Fact (mõõdetud):** Siltide jaotus pakkides 01 kuni 21 on Fact 398, Logic-deduction 170, Theory 112 ja Likely ainult 29, tulemus failis hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt
- **Fact (mõõdetud):** Heuristiline otsing leidis 34 Fact rida, kus esineb sõna nõrk, vaikus, väidab, kuulujutt või teisene, tulemus failis hidden_files/lisp-uuring/checkpoint-pakk22/tulemus.txt
- **Logic-deduction:** Osa neist 34 reast on õigesti Fact, sest väide on vaikuse või vastuolu enda kohta ja vaikus on dokumenteeritud. Aga osa on Fact sildi all nõrga allikaga väide, näiteks teisene koondtabel või müüja väide, kus aus silt oleks Likely koos nõrga allika märkusega. Heuristika ei otsusta, heuristika näitab, kuhu inimene või tugevam kontroll vaadata peab.
- **Logic-deduction:** Likely 29 väidet 709-st on umbes 4 protsenti. Uuringus, kus iga pakk ütleb ausalt, et esmaallikas puudub, on see jaotus kahtlane: kas me teame tõesti peaaegu kõike kindlalt, või libiseb ebakindlus Fact sildi alla koos nõrga allika märkusega. Paki 9 ja 14 auditid viitavad teisele.
- **Theory (julgemalt):** Siltide jaotus ise on checkpointi vääriline arv. Kui Likely osakaal langeb nulli poole, ei tähenda see, et uuring sai kindlamaks; see võib tähendada, et autor hakkas endale valetama. Sildi statistika on aususe termomeeter, mitte ainult kataloog.

## 5. Kombinatsioon ja Marguse nurk: checkpoint pluss värav pluss silt (julgemalt)

- **Logic-deduction:** Kolm kihti vastavad kolmele erinevale küsimusele ja ükski ei kata teist: värav küsib, kas väitel on tõend samal real; silt küsib, kui kindel väide on; checkpoint küsib, kas ajalugu on sama, mis eile. Pakid 17, 18 ja 21 ehitasid iga kihi eraldi, nüüd on näha, et need on üks süsteem kolme küsimusega.
- **Theory (julgemalt):** Future hoped kuju ühe runi lõpuna: värav PASS või BLOCK, uus checkpoint lause ühe reaga ja siltide jaotus kolme arvuga. Margus loeb hommikul kolm rida ja teab, kas ajalugu liikus ausalt, kas tõendid olid kohal ja kas ausus ei libisenud. Kõik muu on masina töö ja pakkide lugemine on valik, mitte kohustus.
- **Logic-deduction:** Otsused, mis ikka Margust ootavad ja mida agent ei tee: värav BLOCK või ainult hoiatus cron-runi lõpus, kattekihi ja reeglite R1 kuni R5 heakskiit, päris võtme loomine ja hoidmine punases tsoonis. Checkpoint ilma allkirjata ja tunnistajata on prototüüp ja silt ütleb seda ausalt.
- **Logic-deduction:** Lost potential nurk tagantjärele: Lisp image maailm oli elav ja muudetav, aga tal puudus checkpoint. Genera image võis eile olla teistsugune ja keegi ei saanud seda tõestada. Image pluss checkpoint pluss tunnistaja on elav süsteem, mis mäletab, kes ta eile oli, ja suudab seda teistele näidata.

## Vastuväited

- **Logic-deduction:** Checkpoint lisab rituaali, mida keegi ei pruugi lugeda. Kui Margus lauset ei vaata ja tunnistajaid ei võrrelda, on kogu kiht ainult ilus räsi failis. Turvalisus, mida ei kasutata, on kulu ilma kasuta.
- **Logic-deduction:** TOFU auk näitab, et süsteem nihutab usaldust, mitte ei kaota seda. Usaldus kolib logi pidajalt tunnistajatele ja esimesele kohtumisele. Kes ütleb, et usaldust enam ei ole, müüb midagi.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 22 kaart checkpoint juure, tunnistaja testide, TOFU augu ja Likely auditi leidudega.
- Järgmine järjekorrast: pika ülesande sulgude mõõtmine mitme mudeliga nägemata ülesannetel; järjepidevuse tõend päris lühikesel kujul prefiksikontrolli asemel; 34 nõrga sõnaga Fact rea käsitsi klassifitseerimine; Schevana litsents, Modus kasutajate arv ja DC esmaallikas ikka vaikus; Marguse otsused värava, võtme ja R1 kuni R5 kohta.
- Tõestamata jäi: kas keegi checkpoint lauset päriselt loeb, kas tunnistajate võrdlus saab rutiiniks, millised 34 reast on tegelikult Likely.
