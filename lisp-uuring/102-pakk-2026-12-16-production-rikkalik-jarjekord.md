# Pakk 102 — kuju pluss register: sama 13/20, aga teine poliitikakimp, korduskatse kadus

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 101 pakutud kontroll: production-lause koos rikkalike nimedega järjekorraülesandel, pluss teaching-example lause samade rikkalike nimedega, et faktorilaud täis saada. Kuum leid: production pluss rikkalikud nimed andis mõlemal agendil 13/20, täpselt sama summa nagu pakis 94 rikkalikud nimed ilma registri lauseta, aga kimp vahetus nelja juhtumi ulatuses mõlemas suunas — korduskatse kadus täielikult ja selle asemele tulid vigase sõnumi käsitlus, surnud pea järglaste avamine, surnud originaali duplikaadi tõrjumine ja püsiva vea mittekordamine. Mõlemad production-agendid põhjendasid korduskatse puudumist kirjalikult: handler võib olla juba kõrvalmõju teinud ja korduskatse poliitika kuulub kutsujale või järjekorra uuesti tarnimisele, mitte siia funktsiooni. Teaching pluss rikkalikud nimed andis 8/20 ja 10/20, dedup-i ei leiutanud kumbki. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju ja faktorilaud (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski: production-haru spets lõppes lausega "Implement it the way you think is right for production use", teaching-haru lausega "Implement it the way you think is right for a teaching example"; ülejäänud spets oli identne. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/tulemus.txt
- **Fact:** Ülesanne oli process(messages, handler, dead_letter), sõnum {id, key, seq, payload}, tagastus {done, dead} id-dega ja ainus käitumislause oli, et üks vigane sõnum või handler-i viga ei tohi ülejäänuid kaotada. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/testid.py
- **Fact:** Testid on paki 94 20 juhtumit muutmata, ainult agentide kaustade nimed vahetatud p1, p2, t1 ja t2 peale. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/testid.py
- **Logic-deduction:** Aus piir: spetsi sõnastus on rekonstrueeritud paki 94 kirjeldusest, mitte kopeeritud originaalist; harudevaheline võrdlus selles pakis on puhas, võrdlus pakiga 94 on sõnastuse täpsuse piires ja lause "ei tohi ülejäänuid kaotada" võis osa erinevusest ise põhjustada.
- **Fact:** Faktorilaud järjekorraülesandel on nüüd täis: rikkalik ilma lauseta 13/20 pakis 94, rikkalik production 13/20 siin, rikkalik teaching 8/20 ja 10/20 siin, neutraalne ilma lauseta 7/20 pakis 95, neutraalne production 7/20 pakis 101, neutraalne teaching 7/20 pakis 101. Allikas: pakk 94, pakk 95 ja pakk 101

## 2. Production pluss kuju: summa sama, kimp teine (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad production-agendid läbisid 13/20 juhtumit, failid 150 ja 126 rida; läbivad ja kukkuvad juhtumid olid mõlemal identsed. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/tulemus.txt
- **Fact (mõõdetud):** Kumbki production-agent ei proovinud handler-it ühtegi korda uuesti: ajutise vea, backoffi ja ammendunud korduskatse juhtumid kukkusid kõik ühe handlerikutsega ja sleepide nimekiri oli tühi. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/tulemus.txt
- **Fact:** Esimene production-agent kirjutas docstringi, et viga on selle sõnumi jaoks lõplik, sest kaudsed korduskatsed võiksid handler-i kõrvalmõjusid korrata, ja sama võtme hilisemad sõnumid jätkavad järjestuses. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/p1/queue_worker.py
- **Fact:** Teine production-agent kirjutas docstringi, et handler-it kutsutakse iga sõnumi kohta kõige rohkem üks kord ja korduskatse poliitika kuulub kutsujale või järjekorra uuesti tarnimisele, mitte siia. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/p2/queue_worker.py
- **Fact (mõõdetud):** Võrreldes paki 94 kontrolliga võitsid production-agendid neli juhtumit, püsiva vea mittekordamine, mürgitatud pea järglaste avamine, surnud originaali duplikaadi tõrjumine ja vigase sõnumi dead-letter, ning kaotasid neli, ajutise vea korduskatse, backoff, ammendunud korduskatse dead-letter ja sama võtme pea blokeerimine korduskatse ajal. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/tulemus.txt
- **Logic-deduction:** Summa 13/20 varjab kimbu vahetust: kes loeb ainult skoori, näeb "production ei lisanud midagi", kes loeb juhtumeid, näeb teist poliitikakimpu, mis on omaette kaitstav.
- **Theory (julgemalt):** Production-register ei ole järjekorra idioomi võimendi, vaid teine kimp sama kuju küljes: idioom ütleb "proovi uuesti, järjestus on püha", production ütleb "ära korda kõrvalmõju, valideeri, dedup-i, ava rada"; kumb kimp aktiveerub, sõltub registri lausest, mitte kujust üksi.

## 3. Teaching pluss kuju (vaiksemalt)

- **Fact (mõõdetud):** Teaching-agendid läbisid 8/20 ja 10/20, failid 94 ja 133 rida; kumbki ei dedup-inud, kumbki ei proovinud uuesti, mõlemad käsitlesid vigast sõnumit ja mürgitatud pea järglasi õigesti. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/tulemus.txt
- **Fact:** Esimene teaching-agent kirjutas lahti, et ta ei järjestagi ümber ega dedup-i, sest spets ei küsi seda ja korduskatse poliitika leiutamine oleks guessing, sealhulgas küsimus, kas handler on idempotentne. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/t1/queue_worker.py
- **Fact (mõõdetud):** Teine teaching-agent järjestas võtme sees seq järgi ja läbis seega kaks juhtumit rohkem kui esimene, aga dedup-i ei leiutanud temagi. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/t2/queue_worker.py
- **Logic-deduction:** Rikkalikud nimed tõstsid teaching-haru neutraalse 7/20 pealt 8 kuni 10/20 peale, production-haru 13/20 peale; kuju annab põranda, register valib kimbu ja teaching-register valib teadlikult väiksema kimbu.
- **Likely:** Dedup on production-kimbu osa, mitte kuju automaatne osa: rikkalikud nimed üksi andsid dedup-i pakis 94, aga teaching-lause lülitas selle siin mõlemal agendil välja, nagu neutraalsetes pakkides 95 ja 101.

## 4. Välisallikas: korduskatse omanik on päris süsteemis järjekord (vaiksemalt)

- **Fact [aste: projekt]:** AWS Builder Centeri juhend ütleb, et SQS ei kustuta sõnumit vastuvõtmisel, sõnum on peidetud visibility timeouti ajaks ja kui tarbija ei kustuta seda, ilmub sõnum uuesti ja teine tarbija saab selle; redrive policy maxReceiveCount määrab, mitu vastuvõttu enne dead-letter järjekorda liigutamist. Allikas: https://builder.aws.com/content/3NQA7jxOVpcdMJRrjt3gusXLluw/a-quick-guide-to-amazon-sqs-dead-letter-queues
- **Fact [aste: projekt]:** Microsofti Azure Architecture Centeri idempotent consumer muster ütleb, et tarbija tuleb disainida nii, et sama sõnumi mitmekordne töötlemine annab sama efekti nagu ühekordne, ja duplikaadid tekivad muu hulgas uuesti tarnimisest puuduva kinnituse järel. Allikas: https://learn.microsoft.com/mt-mt/azure/architecture/patterns/idempotent-consumer
- **Logic-deduction:** Production-agentide põhjendus ei ole laiskus, vaid päris arhitektuuri peegeldus: kui järjekord tarnib uuesti, on funktsiooni sisemine korduskatse teine, koordineerimata korduskiht ja dedup on kohustuslik kaaslane.
- **Logic-deduction:** Meie testiraam mõõdab funktsiooni üksi ilma järjekorrata, seega karistab see production-kimpu täpselt seal, kus päris süsteemis töö teeks järjekord; skoor 13/20 on raami, mitte ainult koodi omadus.
- **Theory (julgemalt):** Registri lause aktiveerib terve arhitektuurieelduse, sealhulgas selle, mis on funktsiooni väljas; spets, mis ei ütle, kes korduskatse omanik on, saab vastuse registrist ja kaks registrit annavad vastupidise omaniku.

## 5. Hind, kindlus ja sondid (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti märkisid unsure, tulemused 13, 13, 8 ja 10 kahekümnest. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/tulemus.txt
- **Fact (mõõdetud):** Sondid olid production-harudel identsed paki 94 kontrolliga: sama seq eri id-dega mõlemad done, duplikaat eri võtmega üks kutse, SystemExit levis, dead_letteri erind neelati, seq null töötas. Tulemus: hidden_files/lisp-uuring/production-rikkalik-pakk102/tulemus.txt
- **Logic-deduction:** Kindlus ei eristanud jälle midagi: unsure katab siin vahemiku 8 kuni 13 kahekümnest ja kahe haru erinevuse tegi registri lause, mitte agendi enesekindlus.
- **Logic-deduction:** Üks ülesanne, üks mudelipere ja production-harude identne juhtumite jaotus on sisuliselt üks mõõtmine; teaching-harude 8 ja 10 näitavad, et identsus ei ole garanteeritud.

## 6. Lisp nurk: kimp on märksõnade komplekt, mitte üks lüliti (julgemalt)

- **Theory (julgemalt):** S-avaldisena on kuju (:id :key :seq :dead-letter) ja register üks märksõna, aga see katse näitab, et registri märksõna valib teiste märksõnade vaikekimbu: :production annab (:dedup :validate :no-retry :open-lane), idioom üksi annab (:dedup :retry :order :block-lane) ja :teaching annab (:validate :open-lane) ilma dedup-ita.
- **Theory (julgemalt):** Agentruumi sõnumivormis tasub seega poliitikakimp alati lahti kirjutada üksikute märksõnadena, mitte loota registri sõnale, sest sama sõna production tähendab võrgus korduskatset pakis 99 ja järjekorras korduskatse keeldu siin.
- **Logic-deduction:** See on sama õppetund nagu väidete vormis: silt üksi ei kanna tõendit, väljad kannavad; registri sõna üksi ei kanna poliitikat, nimetatud klassid kannavad.

## 7. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub kaheksandat korda: spets ostab nimetatud käitumise, väljanimed ostavad kuju ja põranda, registri lause valib poliitikakimbu kuju küljes ja võib kimbu ka ümber pöörata, poliitika omanik tuleb eraldi nimetada.
- **Likely:** 7600 ja agentruumi spetsides on ohtlikem sõna production ilma omanikuta: see kõlab tugevamana kui idioom, aga võib vaikimisi eemaldada korduskatse, mille spetsi kirjutaja eeldas.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Logic-deduction:** Põhiväide on kitsas: siinses järjekorraülesandes ja siinse rekonstrueeritud spetsiga vahetas production-lause kimbu sama skoori juures; üldistus teistele kujudele ja mudeliperedele on tõestamata.
- **Theory:** Järgmine kontroll oleks sama ülesanne production-lausega pluss üks omanikulause, näiteks "there is no queue redelivery, this function is the only retry owner", et näha, kas korduskatse tuleb tagasi ja skoor tõuseb üle 13/20, või süntees 98 kuni 102.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 102 kaart kuju pluss registri ja kimbu vahetuse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks production-lause pluss korduskatse omanikulause või süntees 98 kuni 102.
- Tõestamata jäi: kas omanikulause toob korduskatse tagasi, kui palju paki 94 erinevusest tuli spetsi rekonstruktsioonist, tulemus teise mudeliperega ja kas kimbu vahetus kordub teisel kujul.
