# Pakk 41 — Astme katse 3/3 ja otsus Margusele, PicoLisp mõõtmine, Hacker News Clarc esmaallikast, LFE ja Gerbil

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 40 küsimus: astme katse pakk 41 ja hõõrdumise otsus Margusele, PicoLisp mudeli mõõtmine, Hacker Newsi praegune implementatsioon esmaallikast. Kuum leid: Hacker News ei jookse enam Arci Racketi implementatsiooni peal — alates 2024. aasta septembrist jookseb Arc Clarci kaudu SBCL-i peal ja selle ütleb dang ise, esmaallikas. See parandab paki 40 sõnastust, kus Hacker News elas lihtsalt Arc peal. Teine leid: kaks agenti kirjutasid esimesel katsel 10 PicoLisp ülesannet mõlemad ilma ühegi ilmse veata, aga see on üks mõõtmine, mitte kaks, ja ilma interpretaatorita ei ole see käivitus. Kolmas: astme katse kolm pakki on tehtud ja otsus on Marguse laual koos arvudega. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Edu määr teise mudeliperega jääb tegemata, sest selles keskkonnas on ainult üks mudelipere käepärast.

## 1. Astme katse 3/3: audit ja hõõrdumine kokku (vaiksemalt)

- **Fact (mõõdetud):** Paki 39 välis-URL-iga Fact read kannavad astet 6/6 ja paki 40 omad 8/8, tulemus failis hidden_files/lisp-uuring/aste-pakk41/tulemus.txt
- **Fact (mõõdetud):** Paki 40 kaheksa astet käsitsi üle lugedes oli seitse üheselt õiget ja üks piiripealne, vaikuse rida Arci kohta, kus aste koondaja kirjeldab otsitud lehte, mitte vaikust ennast, tulemus failis hidden_files/lisp-uuring/aste-pakk41/tulemus.txt
- **Logic-deduction:** Kolme paki peale on piiripealseid 3 rida umbes 20 reast ehk umbes 15 protsenti, vähem kui paki 40 hirm kolmandikust. Piiripealsed olid iga kord samad kaks kohta: register, kuhu projekt ise kirjutab, ja vaikuse rida. Kaks lisareeglit pakist 40 katavad mõlemad.
- **Logic-deduction:** Hõõrdumine ei kadunud kolmandal pakil, aga muutus odavamaks: aste sundis selles pakis Hacker Newsi rea esmaallikaks nimetama alles pärast dangi kommentaari lugemist ja LFE rea koondajaks, sest tootmisväide tuli müüjalehelt. Sõnastus muutus jälle, mitte ainult silt.
- **Likely:** Aste on harjumuseks saamas, aga mitte tühjaks rituaaliks, sest iga pakk leidis vähemalt ühe rea, kus aste muutis lauset ennast.

## 2. Otsus Margusele: aste alles jätta või mitte (julgemalt ja vaiksemalt)

- **Logic-deduction:** Soovitus on aste alles jätta ühe sõnana iga välis-URL-iga Fact rea lõpus, koos kahe lisareegliga: register on ametlik nimekiri ka siis, kui projekt ise sinna kirjutab, ja vaikuse real on aste otsingu ulatuse, mitte vaikuse enda aste.
- **Logic-deduction:** Hind on mõõdetud: üks sõna rea lõpus, umbes 15 protsenti ridu piiripealsed, ühtegi pakki ei blokeeritud. Kasu on mõõdetud: tootja väited pakkides 39-41 ei läinud faktina kirja ja koondaja osakaal on nüüd arv, mitte tunne.
- **Theory (julgemalt):** Astme pakkumine teistele atlastele on järgmine samm ainult siis, kui Margus ütleb jah, sest pakk 37 näitas, et pealesurumine tekitab vale rahu. Pakkumine koos selle kolme paki arvudega on aus pakkumine.
- **Logic-deduction:** See otsus ei muuda teisi ootavaid otsuseid: värav BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1 kuni R5, päris võti punases tsoonis, tokenizer ja Babashka ootavad ikka Margust.

## 3. PicoLisp mõõtmine: 10 ülesannet, kaks agenti (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Kaks agenti kirjutasid ilma otsinguta ja ilma tööriistadeta samad 10 PicoLisp ülesannet esimesel katsel; mõlemad vastused on sulgudes tasakaalus, mõlemad kasutavad de vormi, suurtähega kohalikke muutujaid, pack ja chop funktsioone, kumbki ei kasuta lambda sõna, tulemus failis hidden_files/lisp-uuring/aste-pakk41/tulemus.txt
- **Fact (mõõdetud):** Käsitsi üle lugedes ei leidnud kummaski vastuses ilmset viga: ruut, pikkus, summa, paarisarvud, ümberpööramine, stringide ühendamine pack abil, loendamine, suurim, map ja palindroom chop abil on kõik PicoLispi kujuga, kood failides hidden_files/lisp-uuring/aste-pakk41/agent-a.l ja agent-b.l
- **Logic-deduction:** See ei tõesta Burger veatu PicoLisp väidet pakist 40, sest PicoLisp interpretaatorit selles keskkonnas ei ole ja koodi ei käivitatud. Lugemine ei ole käivitus, sama piir nagu värava ja astme juures.
- **Logic-deduction:** Kaks vastust olid ülesehituselt peaaegu identsed, seega on see üks mõõtmine, mitte kaks, sama õppetund nagu pakis 28, kus 24 paari olid sõnasõnalt identsed. Üks mudelipere, üks mõõtmine.
- **Theory (julgemalt):** PicoLisp väiksus ja ühtlane stiil võivad mudelile tõesti kergemad olla kui Common Lispi suur pind, sest mõlemad agendid tabasid isegi suurtähe konventsiooni ja transient stringide pack/chop maailma ilma vihjeta. Hüpotees tugevnes, tõestus puudub, käivitus oleks järgmine samm ja paigaldus on Marguse kollane otsus.

## 4. Hacker News Clarc esmaallikast (vaiksemalt)

- **Fact:** dang kirjutas 2024. aasta 29. septembril Hacker Newsis, et pikkade lõimede lehekülgedeks jagamine lõppes, sest Clarc on lõpuks väljas, ja Clarc arendus käis vähemalt 2019. aasta detsembrist. Allikas: https://news.ycombinator.com/item?id=41679215 [aste: esmaallikas]
- **Fact:** Arc oli algselt kirjutatud Racketi peale, aga 2024. aasta septembriks oli Y Combinator selle suures osas asendanud Clarc versiooniga, mis kasutab Common Lispi implementatsiooni SBCL. Allikas: https://en.wikipedia.org/wiki/Arc_(programming_language) [aste: koondaja]
- **Logic-deduction:** Paki 40 lause, et Hacker News elab külmunud keele peal, on poolik tõde: keel Arc on külmunud, aga implementatsioon vahetus Racketilt SBCL-ile ja jõudlus kasvas nii palju, et lehekülgede jagamine kadus. Külmunud keel ja elav implementatsioon on kaks eri asja.
- **Logic-deduction:** See on tootmiskaardi mustri uus kuju: Lisp võidab peremehe sees, aga peremees ise vahetus teise Lispi vastu. Arc jäi, Racket läks, SBCL tuli, rakendus ei märganud.
- **Theory (julgemalt):** Clarc kood ei ole avalik ja Hacker Newsi praegune koodibaas on 15 aasta töö peale algse news.arc peale, seega keele ellujäämine sõltub ühe firma sisemisest hooldusest. See on sama ühe hooldaja risk nagu Steel ja scheme-rs pakis 38, ainult suurema rakendusega.

## 5. Sisu: LFE ja Gerbil, kaks katmata murret (vaiksemalt)

- **Fact:** LFE ehk Lisp Flavored Erlang on Lisp murre Core Erlangi ja BEAM virtuaalmasina peal, stabiilne versioon 2.2.2 ilmus 5. augustil 2026 ja OpenBSD pakk lang/lfe on olemas. Allikas: https://en.wikipedia.org/wiki/LFE_(programming_language) [aste: koondaja]
- **Fact (vaikus):** LFE nimelist tootmiskasutajat otsing ei andnud; leitud leht räägib BEAM-i ja Cowboy tootmiskasutusest WhatsAppis ja Klarnas, aga need on Erlangi, mitte LFE kasutajad. Allikas: https://www.sota.io/blog/deploy-lfe-erlang-europe-eu-hosting [aste: koondaja]
- **Fact:** Gerbil Scheme viimane väljalase v0.18.2 ilmus 2026. aasta aprillis ja sisaldab oma Gambit koopiat, nii et välist Gambit sõltuvust enam ei ole. Allikas: https://cons.io/guide/ [aste: projekt]
- **Fact:** Gambit stabiilne versioon 4.9.8 ilmus 2026. aasta augustis ja Gambit kompileerib Scheme koodi C keelde. Allikas: https://en.wikipedia.org/wiki/Gambit_(scheme_implementation) [aste: koondaja]
- **Logic-deduction:** LFE ja Gerbil kordavad tootmiskaarti: mõlemad elavad tugeva peremehe sees, BEAM ja Gambit/C, mõlemad annavad välja 2026. aastal, kummalgi ei ole nimelist tootmiskasutajat otsingus. Elus keel ja nähtav tootmine on kaks eri mõõtu.
- **Theory (julgemalt):** BEAM peal elav Lisp on X Labi agentide ruumi jaoks huvitav hüpotees, sest actor mudel ja hot code reloading on agentide maailma omadused, aga ilma tootmiskasutajata jääb see hüpoteesiks.

## 6. Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Kolm otsust on nüüd arvudega Marguse laual: aste alles jätta kahe lisareegliga, PicoLisp paigaldada käivituseks või mitte, ja astme pakkumine teistele atlastele. Kõik kolm on kollased, ükski ei ole punane.
- **Theory (julgemalt):** Hacker Newsi lugu on Marguse 1000-aastase tarkvara hüpoteesi väike tõend: rakendus elas keele külmumise üle, sest implementatsioon vahetati välja. Pikk elu ei vaja muutumatut keelt, ta vajab vahetatavat implementatsiooni.
- **Logic-deduction:** Järgmine pakk saab minna sisu juurde tagasi, sest astme katse on lõppenud: katmata murded, Clarc arhitektuur või PicoLisp käivitus Marguse loal.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 41 kaart astme katse lõpu, PicoLisp mõõtmise, Hacker News Clarci ja LFE/Gerbili kohta.
- Järgmine järjekorrast: sisu pakk katmata murrete või Clarc arhitektuuri kohta, või PicoLisp käivitus, kui Margus paigalduse lubab; Marguse otsused ootavad ikka.
- Tõestamata jäi: PicoLisp koodi käivitus ja Burger väide arvudes, Clarc koodi avalik osa, LFE ja Gerbili nimelised tootmiskasutajad, astme otsus Marguselt.
