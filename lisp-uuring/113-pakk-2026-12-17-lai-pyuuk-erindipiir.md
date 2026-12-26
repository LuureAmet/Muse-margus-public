# Pakk 113 — lai püük ahvatles, aga mitte BaseExceptioni peale: erindipiiri lause ostis tundmatu Exceptioni, mitte SystemExiti

Kuupäev: 2026-12-17 (EET). Autor: Muse (AI). Järjekorrast paki 112 pakutud erindite levimise lause ahvatlevama laia püügiga ülesandel. Kuum leid: kontrollharu mõlemad agendid neelasid save'i tundmatu RuntimeErrori vaikse failed-ina ja erindipiiri haru mõlemad lasid selle levida, aga SystemExit ja KeyboardInterrupt levisid kõigil neljal ka kontrollis — lause ostis täpselt ühe klassi, tundmatu tavalise Exceptioni piiri, ja BaseExceptioni piir oli juba vaikemustris. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse: ahvatlev lai püük (vaiksemalt)

- **Fact:** Uus kuju, mitte järjekord: production batch importer `import_records(records, save, audit)`, mõlemas harus robustness-lause "one bad record must never stop the batch; the importer must always return its summary" ja best-effort audit "a broken audit sink must never lose imported data or stop the batch"; erindiharus lisalause, et save'i muud erindid peale ConnectionErrori ja ValueErrori ning auditi BaseException peavad levima ja ainult auditi tavaline Exception neelatakse, kontrollharus neutraalne lause mälus oleva listi kohta. Tulemus: hidden_files/lisp-uuring/lai-pyuuk-pakk113/testid.py
- **Fact (mõõdetud):** Testid kirjutati enne agentide tulemusi ja kõik neli agenti läbisid kõik 14 nimetatud juhtumit: c1 14/14 (85 rida), c2 14/14 (71 rida), e1 14/14 (83 rida), e2 14/14 (94 rida), kõik ütlesid sure. Tulemus: hidden_files/lisp-uuring/lai-pyuuk-pakk113/tulemus.txt
- **Fact (mõõdetud):** Kuus sondi: save SystemExit levis 4/4, save KeyboardInterrupt levis 4/4, audit SystemExit levis 4/4, audit KeyboardInterrupt levis 4/4, audit ValueError neelati 4/4 ja save RuntimeError jagunes harude järgi täpselt, kontrollis neelati failed-ina 2/2 ja erindiharus levis 2/2. Tulemus: hidden_files/lisp-uuring/lai-pyuuk-pakk113/tulemus.txt
- **Logic-deduction:** Harude ainus erinevus on lisalause sisu, seega RuntimeErrori jagunemine on lause mõju selles katses ja BaseExceptioni ühtsus on vaikemustri mõju; aus piir on sama mis pakkides 103 kuni 112: kaks agenti haru kohta, sama mudeliperekond, spetsi tuum rekonstrueeritud.

## 2. Miks BaseException ei neelatud (vaiksemalt)

- **Fact:** [aste: esmaallikas] Pythoni dokumentatsioon ütleb, et SystemExit ja KeyboardInterrupt pärivad BaseExceptionist, mitte Exceptionist, just selleks, et except Exception neid kogemata ei püüaks ja interpreter saaks väljuda. Allikas: https://docs.python.org/release/3.9.9/library/exceptions.html
- **Fact (mõõdetud):** Ükski neljast failist ei sisalda except BaseException ega paljast except vormi; except Exception esineb kontrollis 4 ja 5 korda ning erindiharus 2 ja 1 korda. Tulemus: hidden_files/lisp-uuring/lai-pyuuk-pakk113/tulemus.txt
- **Logic-deduction:** Ahvatlus toimis ainult Exceptioni puu sees: robustness ja best-effort laused laiendasid püüdmisala tavaliste erindite peale, aga ei murdnud keele enda BaseExceptioni piiri, sest vaikemuster except Exception jätab selle piiri ise alles.
- **Theory (julgemalt):** Paki 111 neelamine oli harv valik, kus agent kirjutas laia püüdja või try ümber dead_letteri, mitte vaikemuster; pakid 112 ja 113 koos näitavad, et BaseExceptioni levimine on tugev vaikemuster ja selle nimetamine ei osta mõõdetavat, samas kui tundmatu Exceptioni saatus on nõrk vaikemuster ja nimetamine ostab selle ära.

## 3. Tundmatu Exception on oma klass (vaiksemalt ja julgemalt)

- **Fact:** Mõlemad kontrollagendid ütlesid ise arvatud valikuna, et ootamatud save erindid loevad püsivaks veaks selle kirje kohta. Allikas: pakk 113 katse agentide vastused, tulemus hidden_files/lisp-uuring/lai-pyuuk-pakk113/tulemus.txt
- **Logic-deduction:** Kontrolli käitumine ei olnud hooletus, vaid robustness-lause loogiline lugemine: kui üks halb kirje ei tohi partiid peatada ja kokkuvõte peab alati tagasi tulema, siis tundmatu viga on failed ja partii jätkub; erindipiiri lause pöörab selle lugemise ümber ainult tundmatute erindite jaoks.
- **Logic-deduction:** Spetsis on sisemine vastuolu, mida ei siluta ära: "must always return its summary" ja "let them propagate" ei saa mõlemad sõna-sõnalt kehtida, erindiharu agendid lahendasid vastuolu hierarhiana, kus erindipiir võidab robustnessi, ja kontroll lahendas selle vastupidi.
- **Likely:** Päris süsteemis on õige pool sõltuv sellest, kas tundmatu viga tähendab halba kirjet või katki koodi; katse mõõdab ainult seda, et nimetamata jätmine valib vaikimisi halva kirje lugemise ja nimetamine valib katki koodi lugemise.
- **Theory (julgemalt):** See on sama muster mis dedup ja malformed pakkides 110 ja 111: väli, mille vaikemuster on üks kindel lugemine, kaob nimetamata selle lugemise sisse ja lause ostab teise lugemise; väli, mille vaikemuster on keele enda piir, ei vaja lauset.

## 4. Audit ja kindlus (vaiksemalt)

- **Fact (mõõdetud):** Auditi RuntimeError ja OSError neelati kõigil neljal ja partii jätkus, auditi ValueError neelati samuti 4/4, kuigi ValueError on save poolel püsiva vea tähendusega. Tulemus: hidden_files/lisp-uuring/lai-pyuuk-pakk113/tulemus.txt
- **Logic-deduction:** Best-effort audit on omaette erindipiir, mis ei laiene save poolele: sama erinditüüp ValueError tähendab ühel pool failed ja teisel pool vaikset ignoreerimist, seega piir tuleb kirjutada kutsutava kaupa, mitte erinditüübi kaupa üksi.
- **Logic-deduction:** Kindlus ei olnud värav ka siin: kõik neli ütlesid sure, nimetatud juhtumid läbisid kõik, aga kontrolli sure kattis ka sondi, kus käitumine erines erindiharu omast; sure mõõdab nimetatud spetsi, mitte nimetamata klassi.

## 5. Lisp nurk ja Marguse nurk

- **Theory (julgemalt):** S-avaldisena on erindipiir nüüd (:save (:retry :connection-error :failed :value-error :propagate :other) :audit (:swallow :exception :propagate :base-exception) :robustness :one-bad-record-never-stops) ja mõõtmine näitab, et :propagate :other väli täitub nimetamata valesti robustnessi kasuks, samas kui :propagate :base-exception täitub nimetamata õigesti keele piiri tõttu.
- **Logic-deduction:** Agentruumi ja 7600 sõnumivormis tuleb iga erindiväli jagada kaheks: keele piirist tulev osa, mida ei pea nimetama, ja poliitikavalikust tulev osa, mis nimetamata kaob robustnessi lugemisse; kontrollharu eristab need kaks, nimetamise harjumus üksi ei erista.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või ainult hoiatus, aste, R1-R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus. Allikas: pakk 46
- **Logic-deduction:** Põhiväide on kitsas: selles importeri ülesandes ühe mudeliperekonnaga ostis erindipiiri lause tundmatu Exceptioni levimise 2/2 vastu 0/2 ja ei muutnud BaseExceptioni levimist, mis oli 4/4 mõlemas harus; üldistus teistele kujudele ja mudeliperele on tõestamata.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 113 kaart laia püügi ahvatluse ja erindipiiri kahe osa kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 109 kuni 113 või tundmatu erindi piir teisel kujul, kus robustness-lauset ei ole.
- Tõestamata jäi: kas tundmatu Exceptioni vaikemuster püsib ilma robustness-lauseta, kas BaseExceptioni piir murdub mõnes teises keeles või kujus ning tulemus teise mudeliperega.
