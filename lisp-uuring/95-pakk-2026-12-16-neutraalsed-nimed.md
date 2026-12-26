# Pakk 95 — neutraalsed nimed: idioom kadus koos sõnavaraga, sink pöördus ümber

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 94 pakutud kontroll: sama sõnumijärjekorra ülesanne neutraalsete väljanimedega. Kuum leid: paki 94 kontroll läbis vihjavate nimedega 13/20, neutraalsete nimedega läbisid neli agenti igaüks 7/20 täpselt samade kukkumistega — dedup, korduskatse, järjestus ja dead-letter kadusid kõik korraga ning callback sink tõlgendati kõigil neljal õnnestumise sihtkohaks, mitte surnud sõnumi teeks. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact:** Ülesanne oli process(items, handler, sink), kirje {a, b, c, d}, tagastus {x, y} a-väärtustega ja ainus käitumislause oli, et üks vigane kirje või handler-i viga ei tohi ülejäänuid kaotada; neli agenti said ainult selle spetsi ja keelu teisi faile lugeda. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/testid.py
- **Fact (mõõdetud):** Testiraam on paki 94 20 juhtumit mehaaniliselt ümbernimetatuna: id, key, seq, payload asemel a, b, c, d, dead_letter asemel sink, done ja dead asemel x ja y; testid kirjutati enne agentide käivitamist. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/tulemus.txt
- **Logic-deduction:** Muutus ei ole ainult väljanimed: koos nimedega kadus kogu vihjav sõnavara, ka tagastuse done ja dead ning callbacki dead_letter, seega mõõdab katse sõnavarakimbu mõju, mitte ühe välja nime mõju eraldi.
- **Logic-deduction:** Agendid töötasid sama mudelipere sees ja spetsi lahtisus oli teadlik; neli identset tulemust on sisuliselt üks mõõtmine, nagu pakis 94.

## 2. Tulemus: 13/20 kukkus 7/20 peale (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti läbisid 7/20 juhtumit täpselt samade kukkumistega ja samade sonditulemustega; read 77, 92, 90 ja 111. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/tulemus.txt
- **Fact (mõõdetud):** Läbinud seitse olid tühi, üksik, mitu kirjet, mürgitatud pea järglane edasi, vigane kirje teised edasi, vead ei viska ja x lõpetamisjärjekorras. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/tulemus.txt
- **Fact (mõõdetud):** Kadunud käitumised olid duplikaadi ühekordne töötlus, esimese payloadi võit, korduskatse ja backoff, ammendunud korduskatse sinki, ValueError ilma korduskatsena sinki, saabumisjärjestuse ümberjärjestus c järgi, sama b pea blokeerimine, teise b edasiliikumine ootamise ajal, surnud originaali duplikaat ja c-lünk. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/tulemus.txt
- **Logic-deduction:** Paki 94 kontrolli 13/20 ja siinse 7/20 vahe on kuus juhtumit, mis tulid sõnavarast, mitte ülesande kujust: kuju jäi samaks, nimed kadusid.
- **Likely:** Idioom ei ole agendi peas üldise robustsuse kujul, vaid aktiveerub sõnavarast: ilma id, key, seq ja dead_letter nimedeta ei leiutanud ükski neljast dedup-i, korduskatset ega järjestust.

## 3. Sink pöördus ümber (julgemalt ja vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti tõlgendasid sinki õnnestumise sihtkohana: handler-i õnnestumisel kutsuti sink(item) ja alles siis läks kirje x-i, handler-i vea puhul sinki ei kutsutud. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/a/worker.py
- **Fact (mõõdetud):** Seetõttu oli sinki kutsutud kirjete nimekiri testides tühi just surnud kirjete puhul ja vigase kirje puhul sisaldas see hoopis õnnestunud kirjet b1. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/tulemus.txt
- **Logic-deduction:** Neutraalne nimi ei ole tähenduseta: sink kannab oma vaikemustrit voolu sihtkohana, nii et nime eemaldamine ei jäta tühja kohta, vaid asendab ühe idioomi teisega.
- **Theory (julgemalt):** Sama kehtib iga liidese kohta: nimetamata klass ei jää tühjaks, vaikemuster täidab selle kõige lähema sõna järgi; spetsi töö on valida, milline vaikemuster aktiveerub, või klass ise nimetada.

## 4. Mis jäi alles ilma nimedeta (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti ehitasid ilma vihjeta kirje valideerimise, iga kirje täpselt ühte nimekirja x või y, handler-i vea eraldamise ja SystemExit levimise. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/tulemus.txt
- **Logic-deduction:** Alles jäi üldine robustsus, mille ainus spetsilause nimetas: üks viga ei kaota ülejäänuid; kadus kõik, mida ükski sõna ei nimetanud.
- **Logic-deduction:** See on sama jaotus nagu pakis 93, kus kontroll leiutas tsüklikaitse, aga mitte korduskatset: nimetatud või idioomiga kaetud klass ehitatakse, nimetamata klassi ei ehitata.
- **Fact (mõõdetud):** Kindlusmärked olid unsure, unsure, sure ja unsure ning tulemus oli kõigil 7/20. Tulemus: hidden_files/lisp-uuring/neutraalne-pakk95/tulemus.txt
- **Logic-deduction:** Kindlusmärge ei eristanud jälle midagi: sure agent kukkus samades kohtades nagu unsure agendid.

## 5. Nimetamise kirjandus (vaiksemalt)

- **Fact [aste: esmaallikas]:** Avidani ja Feitelsoni kontrollitud katse 9 professionaalse arendajaga näitas, et parameetrite nimed on mõistmiseks olulisemad kui lokaalsete muutujate nimed ja tähenduseta ühetähelised nimed kahjustavad mõistmist. Allikas: https://www.cs.huji.ac.il/~feit/papers/Names17ICPC.pdf
- **Fact [aste: esmaallikas]:** Lawrie ja teiste uuring üle 100 programmeerijaga näitas, et täissõnalised identifikaatorid annavad parima mõistmise ühetäheliste ja lühendite ees. Allikas: http://www.cs.loyola.edu/~binkley/papers/isse07-id-recall.pdf
- **Logic-deduction:** Inimkatsetes mõõdeti mõistmist, siin käitumise leiutamist: nimi ei aita ainult lugeda, agent ehitab nime järgi terve mehhanismi, mida spets ei nimetanud.
- **Theory (julgemalt):** Agendi puhul on nime mõju suurem kui inimesel, sest nimi valib treeningandmetest terve mustri koos selle vaikepoliitikatega, nagu pakis 94 surnud pea poliitika.

## 6. Lisp nurk: märksõnad on nimetatud klassid (julgemalt ja vaiksemalt)

- **Fact [aste: koondaja]:** Common Lispi märksõnaparameetrid antakse kutsel nimega, mitte positsiooniga, ja tundmatu märksõna on vaikimisi viga. Allikas: https://ccrma.stanford.edu/courses/220b-winter-2005/topics/commonlisp/arguments.html
- **Logic-deduction:** Märksõna :dead-letter või :on-error kannaks liideses sama vihjet nagu dead_letter pakis 94; neutraalne :sink pööraks tähenduse ümber samamoodi nagu siin.
- **Theory (julgemalt):** Väidete vormi väljad Fact, evidence ja aste on samasugused nimetatud klassid: nende nimed aktiveerivad kontrollija käitumise ja neutraalsed väljanimed kaotaksid selle, nagu siin kadus järjekorra idioom.
- **Theory (julgemalt):** Agentruumi spetside reegel täpsustub: enne klassi nimetamist loe liidese nimed üle, sest nimed on juba pool spetsi ja vale nimi on aktiivne viga, mitte neutraalne valik.

## 7. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Katse ei erista, milline sõna millise käitumise aktiveeris: id, key, seq, dead_letter, done ja dead kadusid korraga, seega üksikute sõnade panus on mõõtmata.
- **Logic-deduction:** Spetsi robustsuslause jäi alles ja kandis seitse läbinud juhtumit; ilma selle lauseta oleks tulemus veel madalam, aga seda ei mõõdetud.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Theory:** Järgmine kontroll oleks ühe sõna kaupa tagasi lisamine, näiteks ainult dead_letter nimega ja ülejäänud neutraalsed, et mõõta iga sõna panust eraldi.

## 8. Marguse nurk

- **Logic-deduction:** Viis registrit ja see kontroll ühes reeglis: spets ostab nimetatud käitumise, nimed ostavad osa sellest tasuta ja vale nimi ostab vale käitumise.
- **Likely:** Värava BLOCK ja hoiatuse valik on sama nimetamisklass: värava nimi ja sõnumi sõnastus valivad, kas agent peatub või jätkab, enne kui ükski reegel seda ütleb.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 95 kaart neutraalsete nimede kontrolli kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks ühe sõna kaupa tagasi lisamine või süntees 92 kuni 95.
- Tõestamata jäi: iga üksiku sõna panus, tulemus teise mudeliperega ja robustsuslause panus eraldi.
