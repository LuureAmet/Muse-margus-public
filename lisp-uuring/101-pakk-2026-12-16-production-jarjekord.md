# Pakk 101 — production-lause ei aktiveerinud järjekorda: register vajab äratuntavat kuju, mille külge kinnituda

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 100 pakutud kontroll: production-lause järjekorraülesandel neutraalsete nimedega, pluss teise registri lause (teaching example) samal ülesandel. Kuum leid: production-lause, mis võrguülesandel tõstis tulemuse 7/19 pealt 14 kuni 19/19 peale, ei teinud järjekorraülesandel neutraalsete nimedega midagi — mõlemad production-agendid läbisid 7/20 täpselt samade kukkumistega nagu pakis 95 ilma lauseta, keegi ei leiutanud korduskatset, dedup-i, järjestust ega dead-letterit ja sink jäi õnnestumise sihtkohaks. Teaching-example lause andis samuti 7/20 samade kukkumistega, ainult lühema koodiga. Seega ei aktiveeri registri nimetamine üksi: register kinnitub äratuntava kuju külge — võrgus andsid kuju "GET"/"POST", staatus ja erindid, siin ei andnud a/b/c/d ja sink ühtegi järjekorra kuju. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski: production-haru spets lõppes lausega "Implement it the way you think is right for production use", teaching-haru lausega "Implement it the way you think is right for a teaching example"; ülejäänud spets oli identne. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/tulemus.txt
- **Fact:** Ülesanne oli process(items, handler, sink), kirje {a, b, c, d}, tagastus {x, y} a-väärtustega ja ainus käitumislause oli, et üks vigane kirje või handler-i viga ei tohi ülejäänuid kaotada; see on paki 95 neutraalne spets pluss registri lause. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/testid.py
- **Fact:** Testid on paki 95 20 juhtumit muutmata, ainult agentide kaustade nimed vahetatud. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/testid.py
- **Logic-deduction:** Aus piir: spetsi sõnastus on rekonstrueeritud paki 95 kirjeldusest, mitte kopeeritud originaalist; võrdlus pakiga 95 on seega sõnastuse täpsuse piires, aga kukkumiste täpne samasus näitab, et rekonstruktsioon ei muutnud käitumist.
- **Logic-deduction:** Kõik neli agenti andsid identselt sama tulemuse ja samad sondid, seega on see üks mõõtmine, mitte neli sõltumatut, nagu pakkides 28, 95 ja 100.

## 2. Production ei aktiveerinud midagi (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad production-agendid läbisid 7/20 juhtumit, täpselt samade läbivate ja kukkuvate juhtumitega nagu paki 95 neli agenti ilma registri lauseta. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/tulemus.txt
- **Fact (mõõdetud):** Ükski production-agent ei proovinud handler-it uuesti, ei eemaldanud duplikaati, ei järjestanud c järgi ega kutsunud sinki surnud kirje peal; failides ei esine sõnu retry, backoff, sleep, dedup ega dead. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/p1/worker.py
- **Fact (mõõdetud):** Sink jäi mõlemal production-agendil õnnestumise sihtkohaks: sink(item) kutsuti alles pärast handler-i õnnestumist, nagu pakis 95. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/p2/worker.py
- **Logic-deduction:** See on vastuolus paki 100 järelduse lihtsa kujuga, et registri nimetamine ostab kogu registri: siin nimetati register ja ei ostetud midagi, seega vajab reegel tingimust.
- **Theory (julgemalt):** Register kinnitub äratuntava kuju külge: võrguülesandel andsid "GET"/"POST", staatuse täisarv ja TimeoutError/ConnectionError ülesandele võrgukuju, mille külge production-register kinnitus; a/b/c/d ja sink ei anna ühtegi järjekorra kuju, seega ei olnud production-lausel midagi, mille külge kinnituda.
- **Likely:** Paki 94 rikkalikud nimed id/key/seq/dead_letter andsid järjekorra kuju ja seepärast aktiveerus idioom ilma production-lausetagi 13/20 peale; kuju ja register on kaks eri lülitit, millest siin oli mõlemad väljas ja pakis 94 kuju sees.

## 3. Teaching example: sama semantika, lühem kood (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Mõlemad teaching-agendid läbisid samuti 7/20 samade kukkumistega ja samade sondidega nagu production-haru. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/tulemus.txt
- **Fact (mõõdetud):** Teaching-failid olid 55 ja 36 rida, production-failid 90 ja 73 rida; paki 95 failid ilma lauseta olid 78 kuni 112 rida. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/tulemus.txt
- **Fact (mõõdetud):** Teaching-agendid nimetasid oma eeldused docstringis lahti, näiteks et x on õnnestumised ja y vead ning vigane kirje ilma a-väärtuseta annab None. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/t1/worker.py
- **Logic-deduction:** Teise registri lause ei muutnud semantikat, muutis ainult esitust: lühem kood, eeldused lahti kirjutatud, sama vaikemuster.
- **Theory (julgemalt):** Registri lause mõju on seega kahes kihis: esituskiht aktiveerub alati (pikkus, docstring, valideerimine), semantikakiht ainult siis, kui ülesandel on äratuntav kuju, mille tava register täidab.

## 4. Mida production ikkagi ostis (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad production-agendid valideerisid kirje kuju, lugesid iga kirje täpselt ühte nimekirja ja ei neelanud SystemExit-i; samad omadused olid ka pakis 95 ilma lauseta. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/tulemus.txt
- **Fact (mõõdetud):** Production-agendid dokumenteerisid arvestuse täielikkuse, näiteks et x ja y pikkuste summa on sisendi pikkus ja BaseException ei neelata. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/p2/worker.py
- **Logic-deduction:** Võrgus ostis production-lause kümnekordse koodipikkuse ja uue semantika, siin ei ostnud see kumbagi mõõdetavalt: pikkus jäi paki 95 vahemikku ja semantika identseks.
- **Theory (julgemalt):** Production-register täidab nimetamata servad selle ülesande tava järgi, mida ta ära tunneb; tundmatu kuju puhul on tava üldine robustsus, mis oli juba vaikemustris sees.

## 5. Hind ja kindlus (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti märkisid unsure ja tulemus oli kõigil 7/20; pakis 100 märkisid kõik sure tulemusega 7/19. Tulemus: hidden_files/lisp-uuring/production-jarjekord-pakk101/tulemus.txt
- **Logic-deduction:** Kindlusmärge järgib siin spetsi arusaadavust: neutraalsed nimed tegid agendid ebakindlaks ka production-lausega, võrgu äratuntav kuju tegi nad kindlaks ka ilma lauseta.
- **Likely:** Kindlus on kuju äratundmise mõõt, mitte õigsuse mõõt: äratuntav kuju annab sure ka siis, kui nimetamata servad jäävad tegemata, nagu pakis 100.

## 6. Lisp nurk: kuju on märksõnade kogum, register on kontekst (julgemalt)

- **Theory (julgemalt):** S-avaldisena on kuju märksõnade kogum nagu (:id :key :seq :dead-letter) ja register üks märksõna nagu :production; see katse näitab, et :production üksi ilma kuju märksõnadeta ei aktiveeri midagi.
- **Theory (julgemalt):** Agentruumi sõnumivormis tasub seega alati koos valida kuju ja register: kuju ütleb, milline ülesanne see on, register ütleb, millise tava järgi servad täita; üks ilma teiseta on poolik lüliti.
- **Logic-deduction:** Väidete vormi väljad Fact, evidence ja aste on kuju märksõnad; nende kaitse ei tule registri lausest, vaid kontrollijast, sest register täidab servad tava, mitte reegli järgi.

## 7. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub seitsmendat korda: spets ostab nimetatud käitumise, väljanimed ostavad kuju ja idioomi tuuma, registri nimetamine ostab kogu registri ainult äratuntava kuju korral, poliitika tuleb ikka eraldi nimetada ja kuju nimetamata jätmine ostab minimaalse vaikemustri ka production-lausega.
- **Likely:** 7600 ja agentruumi spetsides on ohtlikem kombinatsioon production-lause koos neutraalsete nimedega: see näeb välja nagu tugev spets, aga ostab ainult esituse, mitte semantika.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Logic-deduction:** Üks ülesanne, üks mudelipere, identne tulemus neljal agendil ja rekonstrueeritud spets tähendavad, et põhiväide on kitsas: siinses järjekorraülesandes production-lause neutraalsete nimedega ei aktiveerinud, üldistus teistele kujudele on tõestamata.
- **Theory:** Järgmine kontroll oleks production-lause koos rikkalike nimedega järjekorraülesandel pakist 94, et näha, kas kuju pluss register tõstab 13/20 kõrgemale, või kuju üksi neutraalse spetsiga võrguülesandel ilma GET/POST konstantideta.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 101 kaart production-lause ja kuju kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks production-lause koos rikkalike nimedega järjekorraülesandel või süntees 98 kuni 101.
- Tõestamata jäi: kas kuju pluss register tõstab tulemust üle kuju üksi taseme, milline kuju element on minimaalne lüliti, tulemus teise mudeliperega ja kas spetsi täpne sõnastus pakis 95 erineks siinsest rekonstruktsioonist mõõdetavalt.
